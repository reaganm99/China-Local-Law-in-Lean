import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第九条（节选）　乡村房屋建设不得影响国防设施及公路、铁路、水库、消防、管线、防洪等基础设施建设。
直接禁止行为
-/
def check_60a7b5b6846c_9 : Rule := ⟨.direct, "乡村房屋建设", "", "影响国防设施及公路、铁路、水库、消防、管线、防洪等基础设施建设"⟩
theorem rule_60a7b5b6846c_9 (e : Evidence) :
    review check_60a7b5b6846c_9 e = .conflict ↔ conflictFacts check_60a7b5b6846c_9 e :=
  conflict_iff check_60a7b5b6846c_9 e
example : tests check_60a7b5b6846c_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文节选
第十六条（节选）　禁止在公园和广场内建设、经营与公园和广场功能无关的会所、餐馆等商业设施。
直接禁止行为
-/
def check_d0707bcd21d7_16 : Rule := ⟨.direct, "", "", "在公园和广场内建设、经营与公园和广场功能无关的会所、餐馆等商业设施"⟩
theorem rule_d0707bcd21d7_16 (e : Evidence) :
    review check_d0707bcd21d7_16 e = .conflict ↔ conflictFacts check_d0707bcd21d7_16 e :=
  conflict_iff check_d0707bcd21d7_16 e
example : tests check_d0707bcd21d7_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文节选
第十七条（节选）　禁止向公园和广场内倾倒、抛洒废弃物或者排放污水、废水。
直接禁止行为
-/
def check_d0707bcd21d7_17 : Rule := ⟨.direct, "", "", "向公园和广场内倾倒、抛洒废弃物或者排放污水、废水"⟩
theorem rule_d0707bcd21d7_17 (e : Evidence) :
    review check_d0707bcd21d7_17 e = .conflict ↔ conflictFacts check_d0707bcd21d7_17 e :=
  conflict_iff check_d0707bcd21d7_17 e
example : tests check_d0707bcd21d7_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第十四条（节选）　严禁擅自挖掘城市道路。
擅自行为限制
-/
def check_4d364b380e72_14 : Rule := ⟨.unilateral, "", "擅自", "挖掘城市道路"⟩
theorem rule_4d364b380e72_14 (e : Evidence) :
    review check_4d364b380e72_14 e = .conflict ↔ conflictFacts check_4d364b380e72_14 e :=
  conflict_iff check_4d364b380e72_14 e
example : tests check_4d364b380e72_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第十八条（节选）　禁止占用小区出入通道停放车辆影响城市市容。
直接禁止行为
-/
def check_4d364b380e72_18 : Rule := ⟨.direct, "", "", "占用小区出入通道停放车辆影响城市市容"⟩
theorem rule_4d364b380e72_18 (e : Evidence) :
    review check_4d364b380e72_18 e = .conflict ↔ conflictFacts check_4d364b380e72_18 e :=
  conflict_iff check_4d364b380e72_18 e
example : tests check_4d364b380e72_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《永州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473
原文节选
第二十六条（节选）　不得将餐厨垃圾交由未依法取得餐厨垃圾收运、处置资质的单位和个人收运、处置。
直接禁止行为
-/
def check_4d364b380e72_26 : Rule := ⟨.direct, "", "", "将餐厨垃圾交由未依法取得餐厨垃圾收运、处置资质的单位和个人收运、处置"⟩
theorem rule_4d364b380e72_26 (e : Evidence) :
    review check_4d364b380e72_26 e = .conflict ↔ conflictFacts check_4d364b380e72_26 e :=
  conflict_iff check_4d364b380e72_26 e
example : tests check_4d364b380e72_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《永州市森林火源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcf6f5a0572a
原文节选
第五条（节选）　禁止外来人员携带火种火源进入。
直接禁止行为
-/
def check_0fd0789217bb_5 : Rule := ⟨.direct, "", "", "外来人员携带火种火源进入"⟩
theorem rule_0fd0789217bb_5 (e : Evidence) :
    review check_0fd0789217bb_5 e = .conflict ↔ conflictFacts check_0fd0789217bb_5 e :=
  conflict_iff check_0fd0789217bb_5 e
example : tests check_0fd0789217bb_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《永州市舜帝陵保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93
原文节选
第七条（节选）　募捐的财产依法用于舜帝陵的保护、管理和文化传承，任何单位和个人不得侵占、挪用。
直接禁止行为
-/
def check_cf17ff6df55b_7 : Rule := ⟨.direct, "募捐的财产依法用于舜帝陵的保护、管理和文化传承，任何单位和个人", "", "侵占、挪用"⟩
theorem rule_cf17ff6df55b_7 (e : Evidence) :
    review check_cf17ff6df55b_7 e = .conflict ↔ conflictFacts check_cf17ff6df55b_7 e :=
  conflict_iff check_cf17ff6df55b_7 e
example : tests check_cf17ff6df55b_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《永州市舜帝陵保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93
原文节选
第十一条（节选）　在舜帝陵建设控制地带内进行建设工程，不得破坏文物保护单位的历史风貌和周边自然环境；
直接禁止行为
-/
def check_cf17ff6df55b_11 : Rule := ⟨.direct, "在舜帝陵建设控制地带内进行建设工程，", "", "破坏文物保护单位的历史风貌和周边自然环境"⟩
theorem rule_cf17ff6df55b_11 (e : Evidence) :
    review check_cf17ff6df55b_11 e = .conflict ↔ conflictFacts check_cf17ff6df55b_11 e :=
  conflict_iff check_cf17ff6df55b_11 e
example : tests check_cf17ff6df55b_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
