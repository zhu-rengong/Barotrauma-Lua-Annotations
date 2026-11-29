---@meta
--- Auto-generated from System.Xml.XDocument
--- Namespace: System.Xml.Linq

---@class System.Xml.Linq.XAttribute: System.Xml.Linq.XObject
---@field EmptySequence System.Collections.Generic.IEnumerable<System.Xml.Linq.XAttribute>
---@field IsNamespaceDeclaration System.Boolean
---@field Name System.Xml.Linq.XName
---@field NextAttribute System.Xml.Linq.XAttribute
---@field NodeType System.Xml.XmlNodeType
---@field PreviousAttribute System.Xml.Linq.XAttribute
---@field Value System.String
---@field package next System.Xml.Linq.XAttribute
---@field package name System.Xml.Linq.XName
---@field package value System.String
---@overload fun(other: System.Xml.Linq.XAttribute): System.Xml.Linq.XAttribute
---@overload fun(name: System.Xml.Linq.XName, value: System.Object): System.Xml.Linq.XAttribute
CS.System.Xml.Linq.XAttribute = {}

function CS.System.Xml.Linq.XAttribute.Remove() end

---@param value System.Object
function CS.System.Xml.Linq.XAttribute.SetValue(value) end

---@nodiscard
---@return System.String
function CS.System.Xml.Linq.XAttribute.ToString() end

---@package
---@nodiscard
---@return System.Int32
function CS.System.Xml.Linq.XAttribute.GetDeepHashCode() end

---@package
---@nodiscard
---@param ns System.Xml.Linq.XNamespace
---@return System.String
function CS.System.Xml.Linq.XAttribute.GetPrefixOfNamespace(ns) end

---@private
---@param name System.Xml.Linq.XName
---@param value System.String
function CS.System.Xml.Linq.XAttribute.ValidateAttribute(name, value) end

---@overload fun(name: System.Xml.Linq.XName, value: System.Object): System.Xml.Linq.XAttribute
---@param other System.Xml.Linq.XAttribute
---@return System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XAttribute.__new(other) end

---@class System.Xml.Linq.XContainer: System.Xml.Linq.XNode
---@field FirstNode System.Xml.Linq.XNode
---@field LastNode System.Xml.Linq.XNode
---@field package content System.Object
CS.System.Xml.Linq.XContainer = {}

---@overload fun(...: System.Object)
---@param content System.Object
function CS.System.Xml.Linq.XContainer.Add(content) end

---@overload fun(...: System.Object)
---@param content System.Object
function CS.System.Xml.Linq.XContainer.AddFirst(content) end

---@nodiscard
---@return System.Xml.XmlWriter
function CS.System.Xml.Linq.XContainer.CreateWriter() end

---@nodiscard
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XNode>
function CS.System.Xml.Linq.XContainer.DescendantNodes() end

---@nodiscard
---@overload fun(name: System.Xml.Linq.XName): System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XContainer.Descendants() end

---@nodiscard
---@param name System.Xml.Linq.XName
---@return System.Xml.Linq.XElement
function CS.System.Xml.Linq.XContainer.Element(name) end

---@nodiscard
---@overload fun(name: System.Xml.Linq.XName): System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XContainer.Elements() end

---@nodiscard
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XNode>
function CS.System.Xml.Linq.XContainer.Nodes() end

function CS.System.Xml.Linq.XContainer.RemoveNodes() end

---@overload fun(...: System.Object)
---@param content System.Object
function CS.System.Xml.Linq.XContainer.ReplaceNodes(content) end

---@package
---@param a System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XContainer.AddAttribute(a) end

---@package
---@param a System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XContainer.AddAttributeSkipNotify(a) end

---@package
---@param content System.Object
function CS.System.Xml.Linq.XContainer.AddContentSkipNotify(content) end

---@package
---@param n System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.AddNode(n) end

---@package
---@param n System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.AddNodeSkipNotify(n) end

---@package
---@param s System.String
function CS.System.Xml.Linq.XContainer.AddString(s) end

---@package
---@param s System.String
function CS.System.Xml.Linq.XContainer.AddStringSkipNotify(s) end

---@package
---@param n System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.AppendNode(n) end

---@package
---@param n System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.AppendNodeSkipNotify(n) end

---@package
---@param sb System.Text.StringBuilder
function CS.System.Xml.Linq.XContainer.AppendText(sb) end

---@private
---@nodiscard
---@return System.String
function CS.System.Xml.Linq.XContainer.GetTextOnly() end

---@private
---@nodiscard
---@param n System.Xml.Linq.XNode
---@return System.String
function CS.System.Xml.Linq.XContainer.CollectText(n) end

---@package
---@nodiscard
---@param e System.Xml.Linq.XContainer
---@return System.Boolean
function CS.System.Xml.Linq.XContainer.ContentsEqual(e) end

---@package
---@nodiscard
---@return System.Int32
function CS.System.Xml.Linq.XContainer.ContentsHashCode() end

---@package
function CS.System.Xml.Linq.XContainer.ConvertTextToNode() end

---@package
---@nodiscard
---@param self System.Boolean
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XNode>
function CS.System.Xml.Linq.XContainer.GetDescendantNodes(self) end

---@package
---@nodiscard
---@param name System.Xml.Linq.XName
---@param self System.Boolean
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XContainer.GetDescendants(name, self) end

---@private
---@nodiscard
---@param name System.Xml.Linq.XName
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XContainer.GetElements(name) end

---@package
---@nodiscard
---@param value System.Object
---@return System.String
function CS.System.Xml.Linq.XContainer.GetStringValue(value) end

---@package
---@overload fun(r: System.Xml.XmlReader, o: System.Xml.Linq.LoadOptions)
---@param r System.Xml.XmlReader
function CS.System.Xml.Linq.XContainer.ReadContentFrom(r) end

---@package
---@nodiscard
---@async
---@overload fun(r: System.Xml.XmlReader, o: System.Xml.Linq.LoadOptions, cancellationToken: System.Threading.CancellationToken): System.Threading.Tasks.Task
---@param r System.Xml.XmlReader
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task
function CS.System.Xml.Linq.XContainer.ReadContentFromAsync(r, cancellationToken) end

---@package
---@param n System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.RemoveNode(n) end

---@private
function CS.System.Xml.Linq.XContainer.RemoveNodesSkipNotify() end

---@package
---@param node System.Xml.Linq.XNode
---@param previous System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.ValidateNode(node, previous) end

---@package
---@param s System.String
function CS.System.Xml.Linq.XContainer.ValidateString(s) end

---@package
---@param writer System.Xml.XmlWriter
function CS.System.Xml.Linq.XContainer.WriteContentTo(writer) end

---@package
---@nodiscard
---@async
---@param writer System.Xml.XmlWriter
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task
function CS.System.Xml.Linq.XContainer.WriteContentToAsync(writer, cancellationToken) end

---@private
---@param list System.Collections.Generic.List<System.Object>
---@param content System.Object
function CS.System.Xml.Linq.XContainer.AddContentToList(list, content) end

---@package
---@nodiscard
---@param content System.Object
---@return System.Object
function CS.System.Xml.Linq.XContainer.GetContentSnapshot(content) end

---@class System.Xml.Linq.XDocument: System.Xml.Linq.XContainer
---@field Declaration System.Xml.Linq.XDeclaration
---@field DocumentType System.Xml.Linq.XDocumentType
---@field NodeType System.Xml.XmlNodeType
---@field Root System.Xml.Linq.XElement
---@field private _declaration System.Xml.Linq.XDeclaration
---@overload fun(): System.Xml.Linq.XDocument
---@overload fun(...: System.Object): System.Xml.Linq.XDocument
---@overload fun(other: System.Xml.Linq.XDocument): System.Xml.Linq.XDocument
---@overload fun(declaration: System.Xml.Linq.XDeclaration, ...: System.Object): System.Xml.Linq.XDocument
CS.System.Xml.Linq.XDocument = {}

---@nodiscard
---@overload fun(stream: System.IO.Stream): System.Xml.Linq.XDocument
---@overload fun(textReader: System.IO.TextReader): System.Xml.Linq.XDocument
---@overload fun(reader: System.Xml.XmlReader): System.Xml.Linq.XDocument
---@overload fun(uri: System.String, options: System.Xml.Linq.LoadOptions): System.Xml.Linq.XDocument
---@overload fun(stream: System.IO.Stream, options: System.Xml.Linq.LoadOptions): System.Xml.Linq.XDocument
---@overload fun(textReader: System.IO.TextReader, options: System.Xml.Linq.LoadOptions): System.Xml.Linq.XDocument
---@overload fun(reader: System.Xml.XmlReader, options: System.Xml.Linq.LoadOptions): System.Xml.Linq.XDocument
---@param uri System.String
---@return System.Xml.Linq.XDocument
function CS.System.Xml.Linq.XDocument.Load(uri) end

---@nodiscard
---@async
---@overload fun(textReader: System.IO.TextReader, options: System.Xml.Linq.LoadOptions, cancellationToken: System.Threading.CancellationToken): System.Threading.Tasks.Task<System.Xml.Linq.XDocument>
---@overload fun(reader: System.Xml.XmlReader, options: System.Xml.Linq.LoadOptions, cancellationToken: System.Threading.CancellationToken): System.Threading.Tasks.Task<System.Xml.Linq.XDocument>
---@param stream System.IO.Stream
---@param options System.Xml.Linq.LoadOptions
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task<System.Xml.Linq.XDocument>
function CS.System.Xml.Linq.XDocument.LoadAsync(stream, options, cancellationToken) end

---@private
---@nodiscard
---@async
---@param reader System.Xml.XmlReader
---@param options System.Xml.Linq.LoadOptions
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task<System.Xml.Linq.XDocument>
function CS.System.Xml.Linq.XDocument.LoadAsyncInternal(reader, options, cancellationToken) end

---@private
---@nodiscard
---@param reader System.Xml.XmlReader
---@param options System.Xml.Linq.LoadOptions
---@return System.Xml.Linq.XDocument
function CS.System.Xml.Linq.XDocument.InitLoad(reader, options) end

---@nodiscard
---@overload fun(text: System.String, options: System.Xml.Linq.LoadOptions): System.Xml.Linq.XDocument
---@param text System.String
---@return System.Xml.Linq.XDocument
function CS.System.Xml.Linq.XDocument.Parse(text) end

---@overload fun(textWriter: System.IO.TextWriter)
---@overload fun(writer: System.Xml.XmlWriter)
---@overload fun(fileName: System.String)
---@overload fun(stream: System.IO.Stream, options: System.Xml.Linq.SaveOptions)
---@overload fun(textWriter: System.IO.TextWriter, options: System.Xml.Linq.SaveOptions)
---@overload fun(fileName: System.String, options: System.Xml.Linq.SaveOptions)
---@param stream System.IO.Stream
function CS.System.Xml.Linq.XDocument.Save(stream) end

---@nodiscard
---@async
---@overload fun(stream: System.IO.Stream, options: System.Xml.Linq.SaveOptions, cancellationToken: System.Threading.CancellationToken): System.Threading.Tasks.Task
---@overload fun(textWriter: System.IO.TextWriter, options: System.Xml.Linq.SaveOptions, cancellationToken: System.Threading.CancellationToken): System.Threading.Tasks.Task
---@param writer System.Xml.XmlWriter
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task
function CS.System.Xml.Linq.XDocument.SaveAsync(writer, cancellationToken) end

---@param writer System.Xml.XmlWriter
function CS.System.Xml.Linq.XDocument.WriteTo(writer) end

---@nodiscard
---@async
---@param writer System.Xml.XmlWriter
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task
function CS.System.Xml.Linq.XDocument.WriteToAsync(writer, cancellationToken) end

---@private
---@nodiscard
---@async
---@param writer System.Xml.XmlWriter
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task
function CS.System.Xml.Linq.XDocument.WriteToAsyncInternal(writer, cancellationToken) end

---@package
---@param a System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XDocument.AddAttribute(a) end

---@package
---@param a System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XDocument.AddAttributeSkipNotify(a) end

---@package
---@nodiscard
---@return System.Xml.Linq.XNode
function CS.System.Xml.Linq.XDocument.CloneNode() end

---@package
---@nodiscard
---@param node System.Xml.Linq.XNode
---@return System.Boolean
function CS.System.Xml.Linq.XDocument.DeepEquals(node) end

---@package
---@nodiscard
---@return System.Int32
function CS.System.Xml.Linq.XDocument.GetDeepHashCode() end

---@package
---@param node System.Xml.Linq.XNode
---@param previous System.Xml.Linq.XNode
function CS.System.Xml.Linq.XDocument.ValidateNode(node, previous) end

---@private
---@param previous System.Xml.Linq.XNode
---@param allowBefore System.Xml.XmlNodeType
---@param allowAfter System.Xml.XmlNodeType
function CS.System.Xml.Linq.XDocument.ValidateDocument(previous, allowBefore, allowAfter) end

---@package
---@param s System.String
function CS.System.Xml.Linq.XDocument.ValidateString(s) end

---@private
---@nodiscard
---@generic T : System.Xml.Linq.XNode
---@param generic0 userdata
---@return T
function CS.System.Xml.Linq.XDocument.GetFirstNode(generic0) end

---@overload fun(...: System.Object): System.Xml.Linq.XDocument
---@overload fun(other: System.Xml.Linq.XDocument): System.Xml.Linq.XDocument
---@overload fun(declaration: System.Xml.Linq.XDeclaration, ...: System.Object): System.Xml.Linq.XDocument
---@return System.Xml.Linq.XDocument
function CS.System.Xml.Linq.XDocument.__new() end

---@class System.Xml.Linq.XElement: System.Xml.Linq.XContainer
---@field EmptySequence System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
---@field FirstAttribute System.Xml.Linq.XAttribute
---@field HasAttributes System.Boolean
---@field HasElements System.Boolean
---@field IsEmpty System.Boolean
---@field LastAttribute System.Xml.Linq.XAttribute
---@field Name System.Xml.Linq.XName
---@field NodeType System.Xml.XmlNodeType
---@field Value System.String
---@field package name System.Xml.Linq.XName
---@field package lastAttr System.Xml.Linq.XAttribute
---@overload fun(name: System.Xml.Linq.XName): System.Xml.Linq.XElement
---@overload fun(other: System.Xml.Linq.XElement): System.Xml.Linq.XElement
---@overload fun(other: System.Xml.Linq.XStreamingElement): System.Xml.Linq.XElement
---@overload fun(name: System.Xml.Linq.XName, content: System.Object): System.Xml.Linq.XElement
---@overload fun(name: System.Xml.Linq.XName, ...: System.Object): System.Xml.Linq.XElement
CS.System.Xml.Linq.XElement = {}

---@package
---@nodiscard
---@async
---@param r System.Xml.XmlReader
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task<System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XElement.CreateAsync(r, cancellationToken) end

---@overload fun(stream: System.IO.Stream)
---@overload fun(textWriter: System.IO.TextWriter)
---@overload fun(writer: System.Xml.XmlWriter)
---@overload fun(fileName: System.String, options: System.Xml.Linq.SaveOptions)
---@overload fun(stream: System.IO.Stream, options: System.Xml.Linq.SaveOptions)
---@overload fun(textWriter: System.IO.TextWriter, options: System.Xml.Linq.SaveOptions)
---@param fileName System.String
function CS.System.Xml.Linq.XElement.Save(fileName) end

---@nodiscard
---@overload fun(name: System.Xml.Linq.XName): System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XElement.AncestorsAndSelf() end

---@nodiscard
---@param name System.Xml.Linq.XName
---@return System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XElement.Attribute(name) end

---@nodiscard
---@overload fun(name: System.Xml.Linq.XName): System.Collections.Generic.IEnumerable<System.Xml.Linq.XAttribute>
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XAttribute>
function CS.System.Xml.Linq.XElement.Attributes() end

---@nodiscard
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XNode>
function CS.System.Xml.Linq.XElement.DescendantNodesAndSelf() end

---@nodiscard
---@overload fun(name: System.Xml.Linq.XName): System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XElement.DescendantsAndSelf() end

---@nodiscard
---@return System.Xml.Linq.XNamespace
function CS.System.Xml.Linq.XElement.GetDefaultNamespace() end

---@nodiscard
---@param prefix System.String
---@return System.Xml.Linq.XNamespace
function CS.System.Xml.Linq.XElement.GetNamespaceOfPrefix(prefix) end

---@nodiscard
---@param ns System.Xml.Linq.XNamespace
---@return System.String
function CS.System.Xml.Linq.XElement.GetPrefixOfNamespace(ns) end

---@nodiscard
---@overload fun(stream: System.IO.Stream): System.Xml.Linq.XElement
---@overload fun(textReader: System.IO.TextReader): System.Xml.Linq.XElement
---@overload fun(reader: System.Xml.XmlReader): System.Xml.Linq.XElement
---@overload fun(uri: System.String, options: System.Xml.Linq.LoadOptions): System.Xml.Linq.XElement
---@overload fun(stream: System.IO.Stream, options: System.Xml.Linq.LoadOptions): System.Xml.Linq.XElement
---@overload fun(textReader: System.IO.TextReader, options: System.Xml.Linq.LoadOptions): System.Xml.Linq.XElement
---@overload fun(reader: System.Xml.XmlReader, options: System.Xml.Linq.LoadOptions): System.Xml.Linq.XElement
---@param uri System.String
---@return System.Xml.Linq.XElement
function CS.System.Xml.Linq.XElement.Load(uri) end

---@nodiscard
---@async
---@overload fun(textReader: System.IO.TextReader, options: System.Xml.Linq.LoadOptions, cancellationToken: System.Threading.CancellationToken): System.Threading.Tasks.Task<System.Xml.Linq.XElement>
---@overload fun(reader: System.Xml.XmlReader, options: System.Xml.Linq.LoadOptions, cancellationToken: System.Threading.CancellationToken): System.Threading.Tasks.Task<System.Xml.Linq.XElement>
---@param stream System.IO.Stream
---@param options System.Xml.Linq.LoadOptions
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task<System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XElement.LoadAsync(stream, options, cancellationToken) end

---@private
---@nodiscard
---@async
---@param reader System.Xml.XmlReader
---@param options System.Xml.Linq.LoadOptions
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task<System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XElement.LoadAsyncInternal(reader, options, cancellationToken) end

---@nodiscard
---@overload fun(text: System.String, options: System.Xml.Linq.LoadOptions): System.Xml.Linq.XElement
---@param text System.String
---@return System.Xml.Linq.XElement
function CS.System.Xml.Linq.XElement.Parse(text) end

function CS.System.Xml.Linq.XElement.RemoveAll() end

function CS.System.Xml.Linq.XElement.RemoveAttributes() end

---@overload fun(...: System.Object)
---@param content System.Object
function CS.System.Xml.Linq.XElement.ReplaceAll(content) end

---@overload fun(...: System.Object)
---@param content System.Object
function CS.System.Xml.Linq.XElement.ReplaceAttributes(content) end

---@nodiscard
---@async
---@overload fun(stream: System.IO.Stream, options: System.Xml.Linq.SaveOptions, cancellationToken: System.Threading.CancellationToken): System.Threading.Tasks.Task
---@overload fun(textWriter: System.IO.TextWriter, options: System.Xml.Linq.SaveOptions, cancellationToken: System.Threading.CancellationToken): System.Threading.Tasks.Task
---@param writer System.Xml.XmlWriter
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task
function CS.System.Xml.Linq.XElement.SaveAsync(writer, cancellationToken) end

---@private
---@nodiscard
---@async
---@param writer System.Xml.XmlWriter
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task
function CS.System.Xml.Linq.XElement.SaveAsyncInternal(writer, cancellationToken) end

---@param name System.Xml.Linq.XName
---@param value System.Object
function CS.System.Xml.Linq.XElement.SetAttributeValue(name, value) end

---@param name System.Xml.Linq.XName
---@param value System.Object
function CS.System.Xml.Linq.XElement.SetElementValue(name, value) end

---@param value System.Object
function CS.System.Xml.Linq.XElement.SetValue(value) end

---@param writer System.Xml.XmlWriter
function CS.System.Xml.Linq.XElement.WriteTo(writer) end

---@nodiscard
---@async
---@param writer System.Xml.XmlWriter
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task
function CS.System.Xml.Linq.XElement.WriteToAsync(writer, cancellationToken) end

---@private
---@nodiscard
---@return System.Xml.Schema.XmlSchema
function CS.System.Xml.Linq.XElement.GetSchema() end

---@private
---@param reader System.Xml.XmlReader
function CS.System.Xml.Linq.XElement.ReadXml(reader) end

---@private
---@param writer System.Xml.XmlWriter
function CS.System.Xml.Linq.XElement.WriteXml(writer) end

---@package
---@param a System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XElement.AddAttribute(a) end

---@package
---@param a System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XElement.AddAttributeSkipNotify(a) end

---@package
---@param a System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XElement.AppendAttribute(a) end

---@package
---@param a System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XElement.AppendAttributeSkipNotify(a) end

---@private
---@nodiscard
---@param e System.Xml.Linq.XElement
---@return System.Boolean
function CS.System.Xml.Linq.XElement.AttributesEqual(e) end

---@package
---@nodiscard
---@return System.Xml.Linq.XNode
function CS.System.Xml.Linq.XElement.CloneNode() end

---@package
---@nodiscard
---@param node System.Xml.Linq.XNode
---@return System.Boolean
function CS.System.Xml.Linq.XElement.DeepEquals(node) end

---@private
---@nodiscard
---@param name System.Xml.Linq.XName
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XAttribute>
function CS.System.Xml.Linq.XElement.GetAttributes(name) end

---@private
---@nodiscard
---@param prefix System.String
---@param outOfScope System.Xml.Linq.XElement
---@return System.String
function CS.System.Xml.Linq.XElement.GetNamespaceOfPrefixInScope(prefix, outOfScope) end

---@package
---@nodiscard
---@return System.Int32
function CS.System.Xml.Linq.XElement.GetDeepHashCode() end

---@private
---@param r System.Xml.XmlReader
---@param o System.Xml.Linq.LoadOptions
function CS.System.Xml.Linq.XElement.ReadElementFrom(r, o) end

---@private
---@nodiscard
---@async
---@param r System.Xml.XmlReader
---@param o System.Xml.Linq.LoadOptions
---@param cancellationTokentoken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task
function CS.System.Xml.Linq.XElement.ReadElementFromAsync(r, o, cancellationTokentoken) end

---@private
---@param r System.Xml.XmlReader
---@param o System.Xml.Linq.LoadOptions
function CS.System.Xml.Linq.XElement.ReadElementFromImpl(r, o) end

---@package
---@param a System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XElement.RemoveAttribute(a) end

---@private
function CS.System.Xml.Linq.XElement.RemoveAttributesSkipNotify() end

---@package
---@param lineNumber System.Int32
---@param linePosition System.Int32
function CS.System.Xml.Linq.XElement.SetEndElementLineInfo(lineNumber, linePosition) end

---@package
---@param node System.Xml.Linq.XNode
---@param previous System.Xml.Linq.XNode
function CS.System.Xml.Linq.XElement.ValidateNode(node, previous) end

---@overload fun(other: System.Xml.Linq.XElement): System.Xml.Linq.XElement
---@overload fun(other: System.Xml.Linq.XStreamingElement): System.Xml.Linq.XElement
---@overload fun(name: System.Xml.Linq.XName, content: System.Object): System.Xml.Linq.XElement
---@overload fun(name: System.Xml.Linq.XName, ...: System.Object): System.Xml.Linq.XElement
---@param name System.Xml.Linq.XName
---@return System.Xml.Linq.XElement
function CS.System.Xml.Linq.XElement.__new(name) end

---@class System.Xml.Linq.XName: System.Object
---@field LocalName System.String
---@field Namespace System.Xml.Linq.XNamespace
---@field NamespaceName System.String
---@field private _ns System.Xml.Linq.XNamespace
---@field private _localName System.String
---@field private _hashCode System.Int32
CS.System.Xml.Linq.XName = {}

---@nodiscard
---@return System.String
function CS.System.Xml.Linq.XName.ToString() end

---@nodiscard
---@overload fun(localName: System.String, namespaceName: System.String): System.Xml.Linq.XName
---@param expandedName System.String
---@return System.Xml.Linq.XName
function CS.System.Xml.Linq.XName.Get(expandedName) end

---@nodiscard
---@param obj System.Object
---@return System.Boolean
function CS.System.Xml.Linq.XName.Equals(obj) end

---@nodiscard
---@return System.Int32
function CS.System.Xml.Linq.XName.GetHashCode() end

---@private
---@nodiscard
---@param other System.Xml.Linq.XName
---@return System.Boolean
function CS.System.Xml.Linq.XName.Equals(other) end

---@private
---@param info System.Runtime.Serialization.SerializationInfo
---@param context System.Runtime.Serialization.StreamingContext
function CS.System.Xml.Linq.XName.GetObjectData(info, context) end

---@class System.Xml.Linq.XNode: System.Xml.Linq.XObject
---@field NextNode System.Xml.Linq.XNode
---@field PreviousNode System.Xml.Linq.XNode
---@field DocumentOrderComparer System.Xml.Linq.XNodeDocumentOrderComparer
---@field EqualityComparer System.Xml.Linq.XNodeEqualityComparer
---@field package next System.Xml.Linq.XNode
---@field private s_documentOrderComparer System.Xml.Linq.XNodeDocumentOrderComparer
---@field private s_equalityComparer System.Xml.Linq.XNodeEqualityComparer
CS.System.Xml.Linq.XNode = {}

---@overload fun(...: System.Object)
---@param content System.Object
function CS.System.Xml.Linq.XNode.AddAfterSelf(content) end

---@overload fun(...: System.Object)
---@param content System.Object
function CS.System.Xml.Linq.XNode.AddBeforeSelf(content) end

---@nodiscard
---@overload fun(name: System.Xml.Linq.XName): System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XNode.Ancestors() end

---@nodiscard
---@param n1 System.Xml.Linq.XNode
---@param n2 System.Xml.Linq.XNode
---@return System.Int32
function CS.System.Xml.Linq.XNode.CompareDocumentOrder(n1, n2) end

---@nodiscard
---@overload fun(readerOptions: System.Xml.Linq.ReaderOptions): System.Xml.XmlReader
---@return System.Xml.XmlReader
function CS.System.Xml.Linq.XNode.CreateReader() end

---@nodiscard
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XNode>
function CS.System.Xml.Linq.XNode.NodesAfterSelf() end

---@nodiscard
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XNode>
function CS.System.Xml.Linq.XNode.NodesBeforeSelf() end

---@nodiscard
---@overload fun(name: System.Xml.Linq.XName): System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XNode.ElementsAfterSelf() end

---@nodiscard
---@overload fun(name: System.Xml.Linq.XName): System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XNode.ElementsBeforeSelf() end

---@nodiscard
---@param node System.Xml.Linq.XNode
---@return System.Boolean
function CS.System.Xml.Linq.XNode.IsAfter(node) end

---@nodiscard
---@param node System.Xml.Linq.XNode
---@return System.Boolean
function CS.System.Xml.Linq.XNode.IsBefore(node) end

---@nodiscard
---@param reader System.Xml.XmlReader
---@return System.Xml.Linq.XNode
function CS.System.Xml.Linq.XNode.ReadFrom(reader) end

---@nodiscard
---@async
---@param reader System.Xml.XmlReader
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task<System.Xml.Linq.XNode>
function CS.System.Xml.Linq.XNode.ReadFromAsync(reader, cancellationToken) end

---@private
---@nodiscard
---@async
---@param reader System.Xml.XmlReader
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task<System.Xml.Linq.XNode>
function CS.System.Xml.Linq.XNode.ReadFromAsyncInternal(reader, cancellationToken) end

function CS.System.Xml.Linq.XNode.Remove() end

---@overload fun(...: System.Object)
---@param content System.Object
function CS.System.Xml.Linq.XNode.ReplaceWith(content) end

---@nodiscard
---@overload fun(options: System.Xml.Linq.SaveOptions): System.String
---@return System.String
function CS.System.Xml.Linq.XNode.ToString() end

---@nodiscard
---@param n1 System.Xml.Linq.XNode
---@param n2 System.Xml.Linq.XNode
---@return System.Boolean
function CS.System.Xml.Linq.XNode.DeepEquals(n1, n2) end

---@param writer System.Xml.XmlWriter
function CS.System.Xml.Linq.XNode.WriteTo(writer) end

---@nodiscard
---@async
---@param writer System.Xml.XmlWriter
---@param cancellationToken System.Threading.CancellationToken
---@return System.Threading.Tasks.Task
function CS.System.Xml.Linq.XNode.WriteToAsync(writer, cancellationToken) end

---@package
---@param sb System.Text.StringBuilder
function CS.System.Xml.Linq.XNode.AppendText(sb) end

---@package
---@nodiscard
---@return System.Xml.Linq.XNode
function CS.System.Xml.Linq.XNode.CloneNode() end

---@package
---@nodiscard
---@param node System.Xml.Linq.XNode
---@return System.Boolean
function CS.System.Xml.Linq.XNode.DeepEquals(node) end

---@package
---@nodiscard
---@param name System.Xml.Linq.XName
---@param self System.Boolean
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XNode.GetAncestors(name, self) end

---@private
---@nodiscard
---@param name System.Xml.Linq.XName
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XNode.GetElementsAfterSelf(name) end

---@private
---@nodiscard
---@param name System.Xml.Linq.XName
---@return System.Collections.Generic.IEnumerable<System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XNode.GetElementsBeforeSelf(name) end

---@package
---@nodiscard
---@return System.Int32
function CS.System.Xml.Linq.XNode.GetDeepHashCode() end

---@package
---@nodiscard
---@param o System.Xml.Linq.LoadOptions
---@return System.Xml.XmlReaderSettings
function CS.System.Xml.Linq.XNode.GetXmlReaderSettings(o) end

---@package
---@nodiscard
---@param o System.Xml.Linq.SaveOptions
---@return System.Xml.XmlWriterSettings
function CS.System.Xml.Linq.XNode.GetXmlWriterSettings(o) end

---@private
---@nodiscard
---@param o System.Xml.Linq.SaveOptions
---@return System.String
function CS.System.Xml.Linq.XNode.GetXmlString(o) end

---@class System.Xml.Linq.XObject: System.Object
---@field BaseUri System.String
---@field Document System.Xml.Linq.XDocument
---@field NodeType System.Xml.XmlNodeType
---@field Parent System.Xml.Linq.XElement
---@field private ["System.Xml.IXmlLineInfo.LineNumber"] System.Int32
---@field private ["System.Xml.IXmlLineInfo.LinePosition"] System.Int32
---@field package HasBaseUri System.Boolean
---@field package parent System.Xml.Linq.XContainer
---@field package annotations System.Object
CS.System.Xml.Linq.XObject = {}

---@param annotation System.Object
function CS.System.Xml.Linq.XObject.AddAnnotation(annotation) end

---@nodiscard
---@param type System.Type
---@return System.Object
function CS.System.Xml.Linq.XObject.Annotation(type) end

---@private
---@nodiscard
---@param type System.Type
---@return System.Object
function CS.System.Xml.Linq.XObject.AnnotationForSealedType(type) end

---@nodiscard
---@param type System.Type
---@return System.Collections.Generic.IEnumerable<System.Object>
function CS.System.Xml.Linq.XObject.Annotations(type) end

---@private
---@nodiscard
---@param type System.Type
---@return System.Collections.Generic.IEnumerable<System.Object>
function CS.System.Xml.Linq.XObject.AnnotationsIterator(type) end

---@param type System.Type
function CS.System.Xml.Linq.XObject.RemoveAnnotations(type) end

---@private
---@nodiscard
---@return System.Boolean
function CS.System.Xml.Linq.XObject.HasLineInfo() end

---@package
---@nodiscard
---@param sender System.Object
---@param e System.Xml.Linq.XObjectChangeEventArgs
---@return System.Boolean
function CS.System.Xml.Linq.XObject.NotifyChanged(sender, e) end

---@package
---@nodiscard
---@param sender System.Object
---@param e System.Xml.Linq.XObjectChangeEventArgs
---@return System.Boolean
function CS.System.Xml.Linq.XObject.NotifyChanging(sender, e) end

---@package
---@param baseUri System.String
function CS.System.Xml.Linq.XObject.SetBaseUri(baseUri) end

---@package
---@param lineNumber System.Int32
---@param linePosition System.Int32
function CS.System.Xml.Linq.XObject.SetLineInfo(lineNumber, linePosition) end

---@package
---@nodiscard
---@return System.Boolean
function CS.System.Xml.Linq.XObject.SkipNotify() end

---@package
---@nodiscard
---@return System.Xml.Linq.SaveOptions
function CS.System.Xml.Linq.XObject.GetSaveOptionsFromAnnotations() end

---@nodiscard
---@generic T : userdata
---@param generic0 userdata
---@return T
function CS.System.Xml.Linq.XObject.Annotation(generic0) end

---@nodiscard
---@generic T : userdata
---@param generic0 userdata
---@return System.Collections.Generic.IEnumerable<T>
function CS.System.Xml.Linq.XObject.Annotations(generic0) end

---@generic T : userdata
---@param generic0 userdata
function CS.System.Xml.Linq.XObject.RemoveAnnotations(generic0) end
