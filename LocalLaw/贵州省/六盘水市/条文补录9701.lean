import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第五十二条（节选）　地方性法规被修改的，应当同时公布新的法规文本。
应为事项正反记录核对
-/
def check_d653614b330a_52 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "同时公布新的法规文本"⟩
theorem rule_d653614b330a_52 (e : Evidence) :
    (review check_d653614b330a_52 e = present check_d653614b330a_52.mode ↔ eligible check_d653614b330a_52 e ∧
      e.confirms check_d653614b330a_52.conduct = .yes ∧ e.refutes check_d653614b330a_52.conduct = .no) ∧
    (review check_d653614b330a_52 e = absent check_d653614b330a_52.mode ↔ eligible check_d653614b330a_52 e ∧
      e.confirms check_d653614b330a_52.conduct = .no ∧ e.refutes check_d653614b330a_52.conduct = .yes) ∧
    (review check_d653614b330a_52 e = .conflict ↔ eligible check_d653614b330a_52 e ∧
      e.confirms check_d653614b330a_52.conduct = .yes ∧ e.refutes check_d653614b330a_52.conduct = .yes) :=
  outcomes check_d653614b330a_52 e
example : tests check_d653614b330a_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第十五条（节选）　城市人民政府建设行政主管部门应当根据实际情况统筹推进既有管线逐步有序入廊。
应为事项正反记录核对
-/
def check_370a73ff2613_15 : Rule :=
  ⟨"城市人民政府建设行政主管部门", .duty, "根据实际情况统筹推进既有管线逐步有序入廊"⟩
theorem rule_370a73ff2613_15 (e : Evidence) :
    (review check_370a73ff2613_15 e = present check_370a73ff2613_15.mode ↔ eligible check_370a73ff2613_15 e ∧
      e.confirms check_370a73ff2613_15.conduct = .yes ∧ e.refutes check_370a73ff2613_15.conduct = .no) ∧
    (review check_370a73ff2613_15 e = absent check_370a73ff2613_15.mode ↔ eligible check_370a73ff2613_15 e ∧
      e.confirms check_370a73ff2613_15.conduct = .no ∧ e.refutes check_370a73ff2613_15.conduct = .yes) ∧
    (review check_370a73ff2613_15 e = .conflict ↔ eligible check_370a73ff2613_15 e ∧
      e.confirms check_370a73ff2613_15.conduct = .yes ∧ e.refutes check_370a73ff2613_15.conduct = .yes) :=
  outcomes check_370a73ff2613_15 e
example : tests check_370a73ff2613_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第十九条（节选）　管线敷设与管廊建设可以同步进行。
可选事项正反记录核对
-/
def check_370a73ff2613_19 : Rule :=
  ⟨"管线敷设与管廊建设", .choice, "同步进行"⟩
theorem rule_370a73ff2613_19 (e : Evidence) :
    (review check_370a73ff2613_19 e = present check_370a73ff2613_19.mode ↔ eligible check_370a73ff2613_19 e ∧
      e.confirms check_370a73ff2613_19.conduct = .yes ∧ e.refutes check_370a73ff2613_19.conduct = .no) ∧
    (review check_370a73ff2613_19 e = absent check_370a73ff2613_19.mode ↔ eligible check_370a73ff2613_19 e ∧
      e.confirms check_370a73ff2613_19.conduct = .no ∧ e.refutes check_370a73ff2613_19.conduct = .yes) ∧
    (review check_370a73ff2613_19 e = .conflict ↔ eligible check_370a73ff2613_19 e ∧
      e.confirms check_370a73ff2613_19.conduct = .yes ∧ e.refutes check_370a73ff2613_19.conduct = .yes) :=
  outcomes check_370a73ff2613_19 e
example : tests check_370a73ff2613_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第十八条（节选）　生活垃圾分类收集、运输、处理设施的配置和建设应当合理布局、卫生适用、节能环保和便于管理，与分类投放、收集、贮存、运输、利用、处理系统和垃圾产生量、垃圾种类、收运频率、服务半径等相适应。
应为事项正反记录核对
-/
def check_df16c6745c49_18 : Rule :=
  ⟨"生活垃圾分类收集、运输、处理设施的配置和建设", .duty, "合理布局、卫生适用、节能环保和便于管理，与分类投放、收集、贮存、运输、利用、处理系统和垃圾产生量、垃圾种类、收运频率、服务半径等相适应"⟩
theorem rule_df16c6745c49_18 (e : Evidence) :
    (review check_df16c6745c49_18 e = present check_df16c6745c49_18.mode ↔ eligible check_df16c6745c49_18 e ∧
      e.confirms check_df16c6745c49_18.conduct = .yes ∧ e.refutes check_df16c6745c49_18.conduct = .no) ∧
    (review check_df16c6745c49_18 e = absent check_df16c6745c49_18.mode ↔ eligible check_df16c6745c49_18 e ∧
      e.confirms check_df16c6745c49_18.conduct = .no ∧ e.refutes check_df16c6745c49_18.conduct = .yes) ∧
    (review check_df16c6745c49_18 e = .conflict ↔ eligible check_df16c6745c49_18 e ∧
      e.confirms check_df16c6745c49_18.conduct = .yes ∧ e.refutes check_df16c6745c49_18.conduct = .yes) :=
  outcomes check_df16c6745c49_18 e
example : tests check_df16c6745c49_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第二十三条（节选）　直接从水城河流域取用水资源的单位和个人，应当向水行政主管部门申请领取取水许可证，并缴纳水资源费。
应为事项正反记录核对
-/
def check_39885dfe01e3_23 : Rule :=
  ⟨"直接从水城河流域取用水资源的单位和个人，", .duty, "向水行政主管部门申请领取取水许可证，并缴纳水资源费"⟩
theorem rule_39885dfe01e3_23 (e : Evidence) :
    (review check_39885dfe01e3_23 e = present check_39885dfe01e3_23.mode ↔ eligible check_39885dfe01e3_23 e ∧
      e.confirms check_39885dfe01e3_23.conduct = .yes ∧ e.refutes check_39885dfe01e3_23.conduct = .no) ∧
    (review check_39885dfe01e3_23 e = absent check_39885dfe01e3_23.mode ↔ eligible check_39885dfe01e3_23 e ∧
      e.confirms check_39885dfe01e3_23.conduct = .no ∧ e.refutes check_39885dfe01e3_23.conduct = .yes) ∧
    (review check_39885dfe01e3_23 e = .conflict ↔ eligible check_39885dfe01e3_23 e ∧
      e.confirms check_39885dfe01e3_23.conduct = .yes ∧ e.refutes check_39885dfe01e3_23.conduct = .yes) :=
  outcomes check_39885dfe01e3_23 e
example : tests check_39885dfe01e3_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第十条（节选）　海绵城市建设专项规划应当以国土空间总体规划为基础，与详细规划以及城市道路、绿地、水系统、排水防涝等专项规划相衔接，将雨水年径流总量控制率作为刚性控制指标。
应为事项正反记录核对
-/
def check_e478f5c14a75_10 : Rule :=
  ⟨"海绵城市建设专项规划", .duty, "以国土空间总体规划为基础，与详细规划以及城市道路、绿地、水系统、排水防涝等专项规划相衔接，将雨水年径流总量控制率作为刚性控制指标"⟩
theorem rule_e478f5c14a75_10 (e : Evidence) :
    (review check_e478f5c14a75_10 e = present check_e478f5c14a75_10.mode ↔ eligible check_e478f5c14a75_10 e ∧
      e.confirms check_e478f5c14a75_10.conduct = .yes ∧ e.refutes check_e478f5c14a75_10.conduct = .no) ∧
    (review check_e478f5c14a75_10 e = absent check_e478f5c14a75_10.mode ↔ eligible check_e478f5c14a75_10 e ∧
      e.confirms check_e478f5c14a75_10.conduct = .no ∧ e.refutes check_e478f5c14a75_10.conduct = .yes) ∧
    (review check_e478f5c14a75_10 e = .conflict ↔ eligible check_e478f5c14a75_10 e ∧
      e.confirms check_e478f5c14a75_10.conduct = .yes ∧ e.refutes check_e478f5c14a75_10.conduct = .yes) :=
  outcomes check_e478f5c14a75_10 e
example : tests check_e478f5c14a75_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
