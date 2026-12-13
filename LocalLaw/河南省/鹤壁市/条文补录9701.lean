import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第二十八条（节选）　市、浚县人民政府及其有关部门应当把水生态环境保护修复同河道水系治理管护、大运河文化遗产保护利用、文化和旅游融合发展、历史文化名城名镇名村保护相结合，加强大运河沿线古桥、古堤、古码头等历史文物的修缮和保护，促进大运河系统性、整体性保护利用。
应为事项正反记录核对
-/
def check_856b8d6d6417_28 : Rule :=
  ⟨"市、浚县人民政府及其有关部门", .duty, "把水生态环境保护修复同河道水系治理管护、大运河文化遗产保护利用、文化和旅游融合发展、历史文化名城名镇名村保护相结合，加强大运河沿线古桥、古堤、古码头等历史文物的修缮和保护，促进大运河系统性、整体性保护利用"⟩
theorem rule_856b8d6d6417_28 (e : Evidence) :
    (review check_856b8d6d6417_28 e = present check_856b8d6d6417_28.mode ↔ eligible check_856b8d6d6417_28 e ∧
      e.confirms check_856b8d6d6417_28.conduct = .yes ∧ e.refutes check_856b8d6d6417_28.conduct = .no) ∧
    (review check_856b8d6d6417_28 e = absent check_856b8d6d6417_28.mode ↔ eligible check_856b8d6d6417_28 e ∧
      e.confirms check_856b8d6d6417_28.conduct = .no ∧ e.refutes check_856b8d6d6417_28.conduct = .yes) ∧
    (review check_856b8d6d6417_28 e = .conflict ↔ eligible check_856b8d6d6417_28 e ∧
      e.confirms check_856b8d6d6417_28.conduct = .yes ∧ e.refutes check_856b8d6d6417_28.conduct = .yes) :=
  outcomes check_856b8d6d6417_28 e
example : tests check_856b8d6d6417_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第三十六条（节选）　市、卫河流域县级人民政府应当根据海河流域防洪规划、漳卫河系防洪规划和国家、省规定的防洪标准，结合防洪工程实际状况，科学编制本辖区卫河流域防御洪水预案，并及时修订完善。
应为事项正反记录核对
-/
def check_856b8d6d6417_36 : Rule :=
  ⟨"市、卫河流域县级人民政府", .duty, "根据海河流域防洪规划、漳卫河系防洪规划和国家、省规定的防洪标准，结合防洪工程实际状况，科学编制本辖区卫河流域防御洪水预案，并及时修订完善"⟩
theorem rule_856b8d6d6417_36 (e : Evidence) :
    (review check_856b8d6d6417_36 e = present check_856b8d6d6417_36.mode ↔ eligible check_856b8d6d6417_36 e ∧
      e.confirms check_856b8d6d6417_36.conduct = .yes ∧ e.refutes check_856b8d6d6417_36.conduct = .no) ∧
    (review check_856b8d6d6417_36 e = absent check_856b8d6d6417_36.mode ↔ eligible check_856b8d6d6417_36 e ∧
      e.confirms check_856b8d6d6417_36.conduct = .no ∧ e.refutes check_856b8d6d6417_36.conduct = .yes) ∧
    (review check_856b8d6d6417_36 e = .conflict ↔ eligible check_856b8d6d6417_36 e ∧
      e.confirms check_856b8d6d6417_36.conduct = .yes ∧ e.refutes check_856b8d6d6417_36.conduct = .yes) :=
  outcomes check_856b8d6d6417_36 e
example : tests check_856b8d6d6417_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第六条（节选）　地方立法应当从本行政区域的具体情况和实际需要出发，适应经济社会发展和全面深化改革的要求。
应为事项正反记录核对
-/
def check_5839faa4836e_6 : Rule :=
  ⟨"地方立法", .duty, "从本行政区域的具体情况和实际需要出发，适应经济社会发展和全面深化改革的要求"⟩
theorem rule_5839faa4836e_6 (e : Evidence) :
    (review check_5839faa4836e_6 e = present check_5839faa4836e_6.mode ↔ eligible check_5839faa4836e_6 e ∧
      e.confirms check_5839faa4836e_6.conduct = .yes ∧ e.refutes check_5839faa4836e_6.conduct = .no) ∧
    (review check_5839faa4836e_6 e = absent check_5839faa4836e_6.mode ↔ eligible check_5839faa4836e_6 e ∧
      e.confirms check_5839faa4836e_6.conduct = .no ∧ e.refutes check_5839faa4836e_6.conduct = .yes) ∧
    (review check_5839faa4836e_6 e = .conflict ↔ eligible check_5839faa4836e_6 e ∧
      e.confirms check_5839faa4836e_6.conduct = .yes ∧ e.refutes check_5839faa4836e_6.conduct = .yes) :=
  outcomes check_5839faa4836e_6 e
example : tests check_5839faa4836e_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第五十条（节选）　地方性法规部分条文被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_5839faa4836e_50 : Rule :=
  ⟨"地方性法规部分条文被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_5839faa4836e_50 (e : Evidence) :
    (review check_5839faa4836e_50 e = present check_5839faa4836e_50.mode ↔ eligible check_5839faa4836e_50 e ∧
      e.confirms check_5839faa4836e_50.conduct = .yes ∧ e.refutes check_5839faa4836e_50.conduct = .no) ∧
    (review check_5839faa4836e_50 e = absent check_5839faa4836e_50.mode ↔ eligible check_5839faa4836e_50 e ∧
      e.confirms check_5839faa4836e_50.conduct = .no ∧ e.refutes check_5839faa4836e_50.conduct = .yes) ∧
    (review check_5839faa4836e_50 e = .conflict ↔ eligible check_5839faa4836e_50 e ∧
      e.confirms check_5839faa4836e_50.conduct = .yes ∧ e.refutes check_5839faa4836e_50.conduct = .yes) :=
  outcomes check_5839faa4836e_50 e
example : tests check_5839faa4836e_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第二十条（节选）　从事车辆清洗、维修、装饰及专业喷漆的经营者，应当室内或者院内作业，进出口硬化处理，设置沉淀排污设施，保持场所及周边环境整洁。
应为事项正反记录核对
-/
def check_c9df224107f8_20 : Rule :=
  ⟨"从事车辆清洗、维修、装饰及专业喷漆的经营者，", .duty, "室内或者院内作业，进出口硬化处理，设置沉淀排污设施，保持场所及周边环境整洁"⟩
theorem rule_c9df224107f8_20 (e : Evidence) :
    (review check_c9df224107f8_20 e = present check_c9df224107f8_20.mode ↔ eligible check_c9df224107f8_20 e ∧
      e.confirms check_c9df224107f8_20.conduct = .yes ∧ e.refutes check_c9df224107f8_20.conduct = .no) ∧
    (review check_c9df224107f8_20 e = absent check_c9df224107f8_20.mode ↔ eligible check_c9df224107f8_20 e ∧
      e.confirms check_c9df224107f8_20.conduct = .no ∧ e.refutes check_c9df224107f8_20.conduct = .yes) ∧
    (review check_c9df224107f8_20 e = .conflict ↔ eligible check_c9df224107f8_20 e ∧
      e.confirms check_c9df224107f8_20.conduct = .yes ∧ e.refutes check_c9df224107f8_20.conduct = .yes) :=
  outcomes check_c9df224107f8_20 e
example : tests check_c9df224107f8_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。
应为事项正反记录核对
-/
def check_1b642e31db52_3 : Rule :=
  ⟨"大气污染防治", .duty, "以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治"⟩
theorem rule_1b642e31db52_3 (e : Evidence) :
    (review check_1b642e31db52_3 e = present check_1b642e31db52_3.mode ↔ eligible check_1b642e31db52_3 e ∧
      e.confirms check_1b642e31db52_3.conduct = .yes ∧ e.refutes check_1b642e31db52_3.conduct = .no) ∧
    (review check_1b642e31db52_3 e = absent check_1b642e31db52_3.mode ↔ eligible check_1b642e31db52_3 e ∧
      e.confirms check_1b642e31db52_3.conduct = .no ∧ e.refutes check_1b642e31db52_3.conduct = .yes) ∧
    (review check_1b642e31db52_3 e = .conflict ↔ eligible check_1b642e31db52_3 e ∧
      e.confirms check_1b642e31db52_3.conduct = .yes ∧ e.refutes check_1b642e31db52_3.conduct = .yes) :=
  outcomes check_1b642e31db52_3 e
example : tests check_1b642e31db52_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第三十六条（节选）　从事服装干洗和机动车维修等服务活动的经营者，应当按照国家相关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，防止影响周边环境。
应为事项正反记录核对
-/
def check_1b642e31db52_36 : Rule :=
  ⟨"从事服装干洗和机动车维修等服务活动的经营者，", .duty, "按照国家相关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，防止影响周边环境"⟩
theorem rule_1b642e31db52_36 (e : Evidence) :
    (review check_1b642e31db52_36 e = present check_1b642e31db52_36.mode ↔ eligible check_1b642e31db52_36 e ∧
      e.confirms check_1b642e31db52_36.conduct = .yes ∧ e.refutes check_1b642e31db52_36.conduct = .no) ∧
    (review check_1b642e31db52_36 e = absent check_1b642e31db52_36.mode ↔ eligible check_1b642e31db52_36 e ∧
      e.confirms check_1b642e31db52_36.conduct = .no ∧ e.refutes check_1b642e31db52_36.conduct = .yes) ∧
    (review check_1b642e31db52_36 e = .conflict ↔ eligible check_1b642e31db52_36 e ∧
      e.confirms check_1b642e31db52_36.conduct = .yes ∧ e.refutes check_1b642e31db52_36.conduct = .yes) :=
  outcomes check_1b642e31db52_36 e
example : tests check_1b642e31db52_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第三条（节选）　居家社区养老服务应当以老年人服务需求为导向，遵循政府主导、依托社区、家庭尽责、社会参与、市场运作、保障基本的原则。
应为事项正反记录核对
-/
def check_cf4b205d10d3_3 : Rule :=
  ⟨"居家社区养老服务", .duty, "以老年人服务需求为导向，遵循政府主导、依托社区、家庭尽责、社会参与、市场运作、保障基本的原则"⟩
theorem rule_cf4b205d10d3_3 (e : Evidence) :
    (review check_cf4b205d10d3_3 e = present check_cf4b205d10d3_3.mode ↔ eligible check_cf4b205d10d3_3 e ∧
      e.confirms check_cf4b205d10d3_3.conduct = .yes ∧ e.refutes check_cf4b205d10d3_3.conduct = .no) ∧
    (review check_cf4b205d10d3_3 e = absent check_cf4b205d10d3_3.mode ↔ eligible check_cf4b205d10d3_3 e ∧
      e.confirms check_cf4b205d10d3_3.conduct = .no ∧ e.refutes check_cf4b205d10d3_3.conduct = .yes) ∧
    (review check_cf4b205d10d3_3 e = .conflict ↔ eligible check_cf4b205d10d3_3 e ∧
      e.confirms check_cf4b205d10d3_3.conduct = .yes ∧ e.refutes check_cf4b205d10d3_3.conduct = .yes) :=
  outcomes check_cf4b205d10d3_3 e
example : tests check_cf4b205d10d3_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
