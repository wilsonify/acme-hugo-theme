import FormHandler from "formHandler"
import Search from "./search"
import Store from "./store"
import * as Turbo from "@hotwired/turbo"

function init() {
  FormHandler.init();
  Search.init().catch(console.error);
  Store.init().catch(console.error);
  if ('serviceWorker' in navigator && window.location.pathname !== '/offline') {
    const strings = JSON.parse(document.getElementById("js-strings") .content.textContent);
    navigator.serviceWorker.register(strings.serviceWorker, {scope: '/'}).catch(console.error);
  }
  Turbo.start();
}

init();
