import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第七条（节选）　地方立法应当从本市实际需要出发，适应经济社会发展和全面深化改革的要求，突出地方特色。
应为事项正反记录核对
-/
def check_11d725c005da_7 : Rule :=
  ⟨"地方立法", .duty, "从本市实际需要出发，适应经济社会发展和全面深化改革的要求，突出地方特色"⟩
theorem rule_11d725c005da_7 (e : Evidence) :
    (review check_11d725c005da_7 e = present check_11d725c005da_7.mode ↔ eligible check_11d725c005da_7 e ∧
      e.confirms check_11d725c005da_7.conduct = .yes ∧ e.refutes check_11d725c005da_7.conduct = .no) ∧
    (review check_11d725c005da_7 e = absent check_11d725c005da_7.mode ↔ eligible check_11d725c005da_7 e ∧
      e.confirms check_11d725c005da_7.conduct = .no ∧ e.refutes check_11d725c005da_7.conduct = .yes) ∧
    (review check_11d725c005da_7 e = .conflict ↔ eligible check_11d725c005da_7 e ∧
      e.confirms check_11d725c005da_7.conduct = .yes ∧ e.refutes check_11d725c005da_7.conduct = .yes) :=
  outcomes check_11d725c005da_7 e
example : tests check_11d725c005da_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_11d725c005da_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_11d725c005da_8 (e : Evidence) :
    (review check_11d725c005da_8 e = present check_11d725c005da_8.mode ↔ eligible check_11d725c005da_8 e ∧
      e.confirms check_11d725c005da_8.conduct = .yes ∧ e.refutes check_11d725c005da_8.conduct = .no) ∧
    (review check_11d725c005da_8 e = absent check_11d725c005da_8.mode ↔ eligible check_11d725c005da_8 e ∧
      e.confirms check_11d725c005da_8.conduct = .no ∧ e.refutes check_11d725c005da_8.conduct = .yes) ∧
    (review check_11d725c005da_8 e = .conflict ↔ eligible check_11d725c005da_8 e ∧
      e.confirms check_11d725c005da_8.conduct = .yes ∧ e.refutes check_11d725c005da_8.conduct = .yes) :=
  outcomes check_11d725c005da_8 e
example : tests check_11d725c005da_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第七十七条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_11d725c005da_77 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_11d725c005da_77 (e : Evidence) :
    (review check_11d725c005da_77 e = present check_11d725c005da_77.mode ↔ eligible check_11d725c005da_77 e ∧
      e.confirms check_11d725c005da_77.conduct = .yes ∧ e.refutes check_11d725c005da_77.conduct = .no) ∧
    (review check_11d725c005da_77 e = absent check_11d725c005da_77.mode ↔ eligible check_11d725c005da_77 e ∧
      e.confirms check_11d725c005da_77.conduct = .no ∧ e.refutes check_11d725c005da_77.conduct = .yes) ∧
    (review check_11d725c005da_77 e = .conflict ↔ eligible check_11d725c005da_77 e ∧
      e.confirms check_11d725c005da_77.conduct = .yes ∧ e.refutes check_11d725c005da_77.conduct = .yes) :=
  outcomes check_11d725c005da_77 e
example : tests check_11d725c005da_77 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第二十四条（节选）　公共管理和服务机构应当依法依规高效共享公共数据。
应为事项正反记录核对
-/
def check_b7eb3b047e78_24 : Rule :=
  ⟨"公共管理和服务机构", .duty, "依法依规高效共享公共数据"⟩
theorem rule_b7eb3b047e78_24 (e : Evidence) :
    (review check_b7eb3b047e78_24 e = present check_b7eb3b047e78_24.mode ↔ eligible check_b7eb3b047e78_24 e ∧
      e.confirms check_b7eb3b047e78_24.conduct = .yes ∧ e.refutes check_b7eb3b047e78_24.conduct = .no) ∧
    (review check_b7eb3b047e78_24 e = absent check_b7eb3b047e78_24.mode ↔ eligible check_b7eb3b047e78_24 e ∧
      e.confirms check_b7eb3b047e78_24.conduct = .no ∧ e.refutes check_b7eb3b047e78_24.conduct = .yes) ∧
    (review check_b7eb3b047e78_24 e = .conflict ↔ eligible check_b7eb3b047e78_24 e ∧
      e.confirms check_b7eb3b047e78_24.conduct = .yes ∧ e.refutes check_b7eb3b047e78_24.conduct = .yes) :=
  outcomes check_b7eb3b047e78_24 e
example : tests check_b7eb3b047e78_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第四十八条（节选）　本条例施行前已投入使用的机动车停车场，经营者或者管理者应当自本条例施行之日起六个月内，依法进行整改，完善相关手续，向所在辖区的市、县城市管理部门备案。
应为事项正反记录核对
-/
def check_ca3aba27e2bb_48 : Rule :=
  ⟨"本条例施行前已投入使用的机动车停车场，经营者或者管理者", .duty, "自本条例施行之日起六个月内，依法进行整改，完善相关手续，向所在辖区的市、县城市管理部门备案"⟩
theorem rule_ca3aba27e2bb_48 (e : Evidence) :
    (review check_ca3aba27e2bb_48 e = present check_ca3aba27e2bb_48.mode ↔ eligible check_ca3aba27e2bb_48 e ∧
      e.confirms check_ca3aba27e2bb_48.conduct = .yes ∧ e.refutes check_ca3aba27e2bb_48.conduct = .no) ∧
    (review check_ca3aba27e2bb_48 e = absent check_ca3aba27e2bb_48.mode ↔ eligible check_ca3aba27e2bb_48 e ∧
      e.confirms check_ca3aba27e2bb_48.conduct = .no ∧ e.refutes check_ca3aba27e2bb_48.conduct = .yes) ∧
    (review check_ca3aba27e2bb_48 e = .conflict ↔ eligible check_ca3aba27e2bb_48 e ∧
      e.confirms check_ca3aba27e2bb_48.conduct = .yes ∧ e.refutes check_ca3aba27e2bb_48.conduct = .yes) :=
  outcomes check_ca3aba27e2bb_48 e
example : tests check_ca3aba27e2bb_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第七条（节选）　盲人协会、聋人协会、肢残人协会、智力残疾人及亲友协会、精神残疾人及亲友协会等专门协会应当发挥组织和协调作用，代表、联系、团结、服务本类别残疾人，帮助本类别残疾人解决实际困难。
应为事项正反记录核对
-/
def check_4df25df5a7c3_7 : Rule :=
  ⟨"盲人协会、聋人协会、肢残人协会、智力残疾人及亲友协会、精神残疾人及亲友协会等专门协会", .duty, "发挥组织和协调作用，代表、联系、团结、服务本类别残疾人，帮助本类别残疾人解决实际困难"⟩
theorem rule_4df25df5a7c3_7 (e : Evidence) :
    (review check_4df25df5a7c3_7 e = present check_4df25df5a7c3_7.mode ↔ eligible check_4df25df5a7c3_7 e ∧
      e.confirms check_4df25df5a7c3_7.conduct = .yes ∧ e.refutes check_4df25df5a7c3_7.conduct = .no) ∧
    (review check_4df25df5a7c3_7 e = absent check_4df25df5a7c3_7.mode ↔ eligible check_4df25df5a7c3_7 e ∧
      e.confirms check_4df25df5a7c3_7.conduct = .no ∧ e.refutes check_4df25df5a7c3_7.conduct = .yes) ∧
    (review check_4df25df5a7c3_7 e = .conflict ↔ eligible check_4df25df5a7c3_7 e ∧
      e.confirms check_4df25df5a7c3_7.conduct = .yes ∧ e.refutes check_4df25df5a7c3_7.conduct = .yes) :=
  outcomes check_4df25df5a7c3_7 e
example : tests check_4df25df5a7c3_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第三十条（节选）　对有经济困难或者其他原因确需法律援助或者司法救助的残疾人，当地法律援助机构或者人民法院应当给予帮助，依法为其提供法律援助或者司法救助。
应为事项正反记录核对
-/
def check_4df25df5a7c3_30 : Rule :=
  ⟨"对有经济困难或者其他原因确需法律援助或者司法救助的残疾人，当地法律援助机构或者人民法院", .duty, "给予帮助，依法为其提供法律援助或者司法救助"⟩
theorem rule_4df25df5a7c3_30 (e : Evidence) :
    (review check_4df25df5a7c3_30 e = present check_4df25df5a7c3_30.mode ↔ eligible check_4df25df5a7c3_30 e ∧
      e.confirms check_4df25df5a7c3_30.conduct = .yes ∧ e.refutes check_4df25df5a7c3_30.conduct = .no) ∧
    (review check_4df25df5a7c3_30 e = absent check_4df25df5a7c3_30.mode ↔ eligible check_4df25df5a7c3_30 e ∧
      e.confirms check_4df25df5a7c3_30.conduct = .no ∧ e.refutes check_4df25df5a7c3_30.conduct = .yes) ∧
    (review check_4df25df5a7c3_30 e = .conflict ↔ eligible check_4df25df5a7c3_30 e ∧
      e.confirms check_4df25df5a7c3_30.conduct = .yes ∧ e.refutes check_4df25df5a7c3_30.conduct = .yes) :=
  outcomes check_4df25df5a7c3_30 e
example : tests check_4df25df5a7c3_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第十四条（节选）　建设单位应当按照街道办事处或者乡镇人民政府的要求，及时报送筹备召开首次业主大会会议所需的建筑规划总平面图、房屋和建筑物面积清册、业主名册、物业管理区域备案、共用设施设备交付使用、物业服务用房配置等文件资料。
应为事项正反记录核对
-/
def check_cbae8a51b995_14 : Rule :=
  ⟨"建设单位", .duty, "按照街道办事处或者乡镇人民政府的要求，及时报送筹备召开首次业主大会会议所需的建筑规划总平面图、房屋和建筑物面积清册、业主名册、物业管理区域备案、共用设施设备交付使用、物业服务用房配置等文件资料"⟩
theorem rule_cbae8a51b995_14 (e : Evidence) :
    (review check_cbae8a51b995_14 e = present check_cbae8a51b995_14.mode ↔ eligible check_cbae8a51b995_14 e ∧
      e.confirms check_cbae8a51b995_14.conduct = .yes ∧ e.refutes check_cbae8a51b995_14.conduct = .no) ∧
    (review check_cbae8a51b995_14 e = absent check_cbae8a51b995_14.mode ↔ eligible check_cbae8a51b995_14 e ∧
      e.confirms check_cbae8a51b995_14.conduct = .no ∧ e.refutes check_cbae8a51b995_14.conduct = .yes) ∧
    (review check_cbae8a51b995_14 e = .conflict ↔ eligible check_cbae8a51b995_14 e ∧
      e.confirms check_cbae8a51b995_14.conduct = .yes ∧ e.refutes check_cbae8a51b995_14.conduct = .yes) :=
  outcomes check_cbae8a51b995_14 e
example : tests check_cbae8a51b995_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
