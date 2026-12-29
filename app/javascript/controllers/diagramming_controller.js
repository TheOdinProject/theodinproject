import { Controller } from '@hotwired/stimulus'
import mermaid from 'mermaid'

export default class DiagrammingController extends Controller {
  connect () {
    this.render()
  }

  async render () {
    mermaid.initialize({ theme: 'classic-dark' })
    await mermaid.run()
  }
}
