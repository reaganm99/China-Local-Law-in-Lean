import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第十四条（节选）　名城保护对象包括：（一）由义通河、金钟山、文庙片区、大佛寺片区、古城内外历史街巷、集中成片传统民居院落、会馆、寺庙、铸钱局等形成的历史城区整体格局和风貌；（二）白雾村古老民居名宅、会馆、祠堂、寺庙等形成的整体格局和风貌；
列举前两项归类核对
-/
def check_0fee583408cd_14 : Rule :=
  ⟨"名城保护对象包括", .member, "由义通河、金钟山、文庙片区、大佛寺片区、古城内外历史街巷、集中成片传统民居院落、会馆、寺庙、铸钱局等形成的历史城区整体格局和风貌", "白雾村古老民居名宅、会馆、祠堂、寺庙等形成的整体格局和风貌"⟩
theorem rule_0fee583408cd_14 (e : Evidence) (i : Position) :
    review check_0fee583408cd_14 e i = .listed ↔
    e.applies check_0fee583408cd_14 i (words check_0fee583408cd_14 i) = .yes ∧
    e.fact check_0fee583408cd_14 i (words check_0fee583408cd_14 i) = .yes :=
  positive_iff check_0fee583408cd_14 e i
example : tests check_0fee583408cd_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第二十二条（节选）　施工现场应当符合以下规定：（一）施工现场应当封闭施工，施工区、加工区、办公区、生活区划分清晰，并采取相应的隔离措施；（二）施工现场办公、宿舍、食堂、厕所、娱乐等临时用房应当符合安全、环保、卫生、消防等有关规定；
列举前两项分别核对
-/
def check_cb872867fa85_22 : Rule :=
  ⟨"施工现场应当符合以下规定", .must, "施工现场应当封闭施工，施工区、加工区、办公区、生活区划分清晰，并采取相应的隔离措施", "施工现场办公、宿舍、食堂、厕所、娱乐等临时用房应当符合安全、环保、卫生、消防等有关规定"⟩
theorem rule_cb872867fa85_22 (e : Evidence) (i : Position) :
    review check_cb872867fa85_22 e i = .fulfilled ↔
    e.applies check_cb872867fa85_22 i (words check_cb872867fa85_22 i) = .yes ∧
    e.fact check_cb872867fa85_22 i (words check_cb872867fa85_22 i) = .yes :=
  positive_iff check_cb872867fa85_22 e i
example : tests check_cb872867fa85_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第二十三条（节选）　施工现场大气污染防治应当符合以下规定：（一）施工现场应当采用隔离、洒水等措施，防止扬尘；（二）土方和物料应当集中堆放，裸露的场地和集中堆放的土方应当覆盖、固化或者绿化；
列举前两项分别核对
-/
def check_cb872867fa85_23 : Rule :=
  ⟨"施工现场大气污染防治应当符合以下规定", .must, "施工现场应当采用隔离、洒水等措施，防止扬尘", "土方和物料应当集中堆放，裸露的场地和集中堆放的土方应当覆盖、固化或者绿化"⟩
theorem rule_cb872867fa85_23 (e : Evidence) (i : Position) :
    review check_cb872867fa85_23 e i = .fulfilled ↔
    e.applies check_cb872867fa85_23 i (words check_cb872867fa85_23 i) = .yes ∧
    e.fact check_cb872867fa85_23 i (words check_cb872867fa85_23 i) = .yes :=
  positive_iff check_cb872867fa85_23 e i
example : tests check_cb872867fa85_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第二十四条（节选）　施工现场水污染防治应当符合以下规定：（一）施工现场污水经过处理后排入市政管网或者非市政管网均应达到国家有关排放标准；（二）施工现场应当设置水冲式或者移动式厕所，厕所地面硬化，化粪池应当做防渗处理；
列举前两项分别核对
-/
def check_cb872867fa85_24 : Rule :=
  ⟨"施工现场水污染防治应当符合以下规定", .must, "施工现场污水经过处理后排入市政管网或者非市政管网均应达到国家有关排放标准", "施工现场应当设置水冲式或者移动式厕所，厕所地面硬化，化粪池应当做防渗处理"⟩
theorem rule_cb872867fa85_24 (e : Evidence) (i : Position) :
    review check_cb872867fa85_24 e i = .fulfilled ↔
    e.applies check_cb872867fa85_24 i (words check_cb872867fa85_24 i) = .yes ∧
    e.fact check_cb872867fa85_24 i (words check_cb872867fa85_24 i) = .yes :=
  positive_iff check_cb872867fa85_24 e i
example : tests check_cb872867fa85_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第二十五条（节选）　施工现场噪声污染防治应当符合以下规定：（一）按照建筑施工场界环境噪声排放标准的要求，采取相应的降噪措施；（二）在城市建成区和医院、学校、科研单位、公共场所、住宅及周边区域，不得在晚10点至晨6点之间进行产生环境噪声污染的建筑、装修和加工活动。
列举前两项分别核对
-/
def check_cb872867fa85_25 : Rule :=
  ⟨"施工现场噪声污染防治应当符合以下规定", .must, "按照建筑施工场界环境噪声排放标准的要求，采取相应的降噪措施", "在城市建成区和医院、学校、科研单位、公共场所、住宅及周边区域，不得在晚10点至晨6点之间进行产生环境噪声污染的建筑、装修和加工活动"⟩
theorem rule_cb872867fa85_25 (e : Evidence) (i : Position) :
    review check_cb872867fa85_25 e i = .fulfilled ↔
    e.applies check_cb872867fa85_25 i (words check_cb872867fa85_25 i) = .yes ∧
    e.fact check_cb872867fa85_25 i (words check_cb872867fa85_25 i) = .yes :=
  positive_iff check_cb872867fa85_25 e i
example : tests check_cb872867fa85_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第二十六条（节选）　施工现场固体废物污染防治应当符合以下规定：（一）土方、渣土和建筑垃圾运输应当使用符合要求的密闭式运输车辆或者采取覆盖措施，不得遗撒、滴漏，不得偷倒乱倒渣土、建筑垃圾；（二）存放的油料、化学溶剂等物品应当设有专门的库房，地面进行防渗漏处理；
列举前两项分别核对
-/
def check_cb872867fa85_26 : Rule :=
  ⟨"施工现场固体废物污染防治应当符合以下规定", .must, "土方、渣土和建筑垃圾运输应当使用符合要求的密闭式运输车辆或者采取覆盖措施，不得遗撒、滴漏，不得偷倒乱倒渣土、建筑垃圾", "存放的油料、化学溶剂等物品应当设有专门的库房，地面进行防渗漏处理"⟩
theorem rule_cb872867fa85_26 (e : Evidence) (i : Position) :
    review check_cb872867fa85_26 e i = .fulfilled ↔
    e.applies check_cb872867fa85_26 i (words check_cb872867fa85_26 i) = .yes ∧
    e.fact check_cb872867fa85_26 i (words check_cb872867fa85_26 i) = .yes :=
  positive_iff check_cb872867fa85_26 e i
example : tests check_cb872867fa85_26 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第三条（节选）　本条例所称红色资源，是指中国共产党团结带领各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、教育意义、纪念意义的重要物质资源和非物质资源，包括：（一）遗址遗迹、旧址、场所、纪念设施、烈士陵园等不可移动红色物质资源；（二）档案、文献、手稿、文字资料、声像资料等可移动红色物质资源；
列举前两项归类核对
-/
def check_aa0101900a5b_3 : Rule :=
  ⟨"本条例所称红色资源，是指中国共产党团结带领各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、教育意义、纪念意义的重要物质资源和非物质资源，包括", .member, "遗址遗迹、旧址、场所、纪念设施、烈士陵园等不可移动红色物质资源", "档案、文献、手稿、文字资料、声像资料等可移动红色物质资源"⟩
theorem rule_aa0101900a5b_3 (e : Evidence) (i : Position) :
    review check_aa0101900a5b_3 e i = .listed ↔
    e.applies check_aa0101900a5b_3 i (words check_aa0101900a5b_3 i) = .yes ∧
    e.fact check_aa0101900a5b_3 i (words check_aa0101900a5b_3 i) = .yes :=
  positive_iff check_aa0101900a5b_3 e i
example : tests check_aa0101900a5b_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
