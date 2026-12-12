import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第五条（节选）　地方性法规不得与宪法、法律、行政法规和省地方性法规相抵触。
直接禁止行为
-/
def check_7ec78885903d_5 : Rule := ⟨.direct, "地方性法规", "", "与宪法、法律、行政法规和省地方性法规相抵触"⟩
theorem rule_7ec78885903d_5 (e : Evidence) :
    review check_7ec78885903d_5 e = .conflict ↔ conflictFacts check_7ec78885903d_5 e :=
  conflict_iff check_7ec78885903d_5 e
example : tests check_7ec78885903d_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第十五条（节选）　禁止单位、家庭和个人随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾。
直接禁止行为
-/
def check_50c6c4896d6c_15 : Rule := ⟨.direct, "", "", "单位、家庭和个人随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾"⟩
theorem rule_50c6c4896d6c_15 (e : Evidence) :
    review check_50c6c4896d6c_15 e = .conflict ↔ conflictFacts check_50c6c4896d6c_15 e :=
  conflict_iff check_50c6c4896d6c_15 e
example : tests check_50c6c4896d6c_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铁岭市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0
原文节选
第二十条（节选）　街道两侧和公共场所周边的店铺经营者不得超出门窗、外墙进行店外经营、作业或者展示、堆放商品。
直接禁止行为
-/
def check_833ce8ac83b0_20 : Rule := ⟨.direct, "街道两侧和公共场所周边的店铺经营者", "", "超出门窗、外墙进行店外经营、作业或者展示、堆放商品"⟩
theorem rule_833ce8ac83b0_20 (e : Evidence) :
    review check_833ce8ac83b0_20 e = .conflict ↔ conflictFacts check_833ce8ac83b0_20 e :=
  conflict_iff check_833ce8ac83b0_20 e
example : tests check_833ce8ac83b0_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第二十一条（节选）　依法建设并已投入使用的停车场，不得擅自停止使用或者改变用途。
擅自行为限制
-/
def check_b2fa615ae99b_21 : Rule := ⟨.unilateral, "依法建设并已投入使用的停车场，", "擅自", "停止使用或者改变用途"⟩
theorem rule_b2fa615ae99b_21 (e : Evidence) :
    review check_b2fa615ae99b_21 e = .conflict ↔ conflictFacts check_b2fa615ae99b_21 e :=
  conflict_iff check_b2fa615ae99b_21 e
example : tests check_b2fa615ae99b_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第二十八条（节选）　严禁废弃的机动车停放在公共道路、公共停车场、公共停车泊位、公共绿地、市政桥下、闲置空地、居住区等公共区域。
直接禁止行为
-/
def check_b2fa615ae99b_28 : Rule := ⟨.direct, "", "", "废弃的机动车停放在公共道路、公共停车场、公共停车泊位、公共绿地、市政桥下、闲置空地、居住区等公共区域"⟩
theorem rule_b2fa615ae99b_28 (e : Evidence) :
    review check_b2fa615ae99b_28 e = .conflict ↔ conflictFacts check_b2fa615ae99b_28 e :=
  conflict_iff check_b2fa615ae99b_28 e
example : tests check_b2fa615ae99b_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第十四条（节选）　禁止建设向湿地公园排放污水的设施或者设置可能造成湿地公园污染的有毒有害物质、废弃物、垃圾倾倒区。
直接禁止行为
-/
def check_09a088c37066_14 : Rule := ⟨.direct, "", "", "建设向湿地公园排放污水的设施或者设置可能造成湿地公园污染的有毒有害物质、废弃物、垃圾倾倒区"⟩
theorem rule_09a088c37066_14 (e : Evidence) :
    review check_09a088c37066_14 e = .conflict ↔ conflictFacts check_09a088c37066_14 e :=
  conflict_iff check_09a088c37066_14 e
example : tests check_09a088c37066_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
