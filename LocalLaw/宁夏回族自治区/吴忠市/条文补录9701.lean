import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第六条（节选）　地方立法应当坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作机制。
应为事项正反记录核对
-/
def check_de56739a2c3a_6 : Rule :=
  ⟨"地方立法", .duty, "坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作机制"⟩
theorem rule_de56739a2c3a_6 (e : Evidence) :
    (review check_de56739a2c3a_6 e = present check_de56739a2c3a_6.mode ↔ eligible check_de56739a2c3a_6 e ∧
      e.confirms check_de56739a2c3a_6.conduct = .yes ∧ e.refutes check_de56739a2c3a_6.conduct = .no) ∧
    (review check_de56739a2c3a_6 e = absent check_de56739a2c3a_6.mode ↔ eligible check_de56739a2c3a_6 e ∧
      e.confirms check_de56739a2c3a_6.conduct = .no ∧ e.refutes check_de56739a2c3a_6.conduct = .yes) ∧
    (review check_de56739a2c3a_6 e = .conflict ↔ eligible check_de56739a2c3a_6 e ∧
      e.confirms check_de56739a2c3a_6.conduct = .yes ∧ e.refutes check_de56739a2c3a_6.conduct = .yes) :=
  outcomes check_de56739a2c3a_6 e
example : tests check_de56739a2c3a_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第四十五条（节选）　本条例施行前已投入使用的公共停车场、向社会提供停车服务的专用停车场不符合本条例第二十二条规定的，应当自本条例施行之日起三个月内进行备案。
应为事项正反记录核对
-/
def check_566527715ce2_45 : Rule :=
  ⟨"本条例施行前已投入使用的公共停车场、向社会提供停车服务的专用停车场不符合本条例第二十二条规定的，", .duty, "自本条例施行之日起三个月内进行备案"⟩
theorem rule_566527715ce2_45 (e : Evidence) :
    (review check_566527715ce2_45 e = present check_566527715ce2_45.mode ↔ eligible check_566527715ce2_45 e ∧
      e.confirms check_566527715ce2_45.conduct = .yes ∧ e.refutes check_566527715ce2_45.conduct = .no) ∧
    (review check_566527715ce2_45 e = absent check_566527715ce2_45.mode ↔ eligible check_566527715ce2_45 e ∧
      e.confirms check_566527715ce2_45.conduct = .no ∧ e.refutes check_566527715ce2_45.conduct = .yes) ∧
    (review check_566527715ce2_45 e = .conflict ↔ eligible check_566527715ce2_45 e ∧
      e.confirms check_566527715ce2_45.conduct = .yes ∧ e.refutes check_566527715ce2_45.conduct = .yes) :=
  outcomes check_566527715ce2_45 e
example : tests check_566527715ce2_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第四条（节选）　文明行为促进工作应当坚持以人为本、教育为主、全民参与、共建共享的原则。
应为事项正反记录核对
-/
def check_04fb399c6b68_4 : Rule :=
  ⟨"文明行为促进工作", .duty, "坚持以人为本、教育为主、全民参与、共建共享的原则"⟩
theorem rule_04fb399c6b68_4 (e : Evidence) :
    (review check_04fb399c6b68_4 e = present check_04fb399c6b68_4.mode ↔ eligible check_04fb399c6b68_4 e ∧
      e.confirms check_04fb399c6b68_4.conduct = .yes ∧ e.refutes check_04fb399c6b68_4.conduct = .no) ∧
    (review check_04fb399c6b68_4 e = absent check_04fb399c6b68_4.mode ↔ eligible check_04fb399c6b68_4 e ∧
      e.confirms check_04fb399c6b68_4.conduct = .no ∧ e.refutes check_04fb399c6b68_4.conduct = .yes) ∧
    (review check_04fb399c6b68_4 e = .conflict ↔ eligible check_04fb399c6b68_4 e ∧
      e.confirms check_04fb399c6b68_4.conduct = .yes ∧ e.refutes check_04fb399c6b68_4.conduct = .yes) :=
  outcomes check_04fb399c6b68_4 e
example : tests check_04fb399c6b68_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第十三条（节选）　编制村庄规划应当遵守法律、法规，执行国家和自治区标准、技术规范以及编制规程，依据上位规划并与农田水利、道路交通、全域旅游等专项规划衔接。
应为事项正反记录核对
-/
def check_d03d68c0bed9_13 : Rule :=
  ⟨"编制村庄规划", .duty, "遵守法律、法规，执行国家和自治区标准、技术规范以及编制规程，依据上位规划并与农田水利、道路交通、全域旅游等专项规划衔接"⟩
theorem rule_d03d68c0bed9_13 (e : Evidence) :
    (review check_d03d68c0bed9_13 e = present check_d03d68c0bed9_13.mode ↔ eligible check_d03d68c0bed9_13 e ∧
      e.confirms check_d03d68c0bed9_13.conduct = .yes ∧ e.refutes check_d03d68c0bed9_13.conduct = .no) ∧
    (review check_d03d68c0bed9_13 e = absent check_d03d68c0bed9_13.mode ↔ eligible check_d03d68c0bed9_13 e ∧
      e.confirms check_d03d68c0bed9_13.conduct = .no ∧ e.refutes check_d03d68c0bed9_13.conduct = .yes) ∧
    (review check_d03d68c0bed9_13 e = .conflict ↔ eligible check_d03d68c0bed9_13 e ∧
      e.confirms check_d03d68c0bed9_13.conduct = .yes ∧ e.refutes check_d03d68c0bed9_13.conduct = .yes) :=
  outcomes check_d03d68c0bed9_13 e
example : tests check_d03d68c0bed9_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第三十条（节选）　村庄建设应当先规划后建设。
应为事项正反记录核对
-/
def check_d03d68c0bed9_30 : Rule :=
  ⟨"村庄建设", .duty, "先规划后建设"⟩
theorem rule_d03d68c0bed9_30 (e : Evidence) :
    (review check_d03d68c0bed9_30 e = present check_d03d68c0bed9_30.mode ↔ eligible check_d03d68c0bed9_30 e ∧
      e.confirms check_d03d68c0bed9_30.conduct = .yes ∧ e.refutes check_d03d68c0bed9_30.conduct = .no) ∧
    (review check_d03d68c0bed9_30 e = absent check_d03d68c0bed9_30.mode ↔ eligible check_d03d68c0bed9_30 e ∧
      e.confirms check_d03d68c0bed9_30.conduct = .no ∧ e.refutes check_d03d68c0bed9_30.conduct = .yes) ∧
    (review check_d03d68c0bed9_30 e = .conflict ↔ eligible check_d03d68c0bed9_30 e ∧
      e.confirms check_d03d68c0bed9_30.conduct = .yes ∧ e.refutes check_d03d68c0bed9_30.conduct = .yes) :=
  outcomes check_d03d68c0bed9_30 e
example : tests check_d03d68c0bed9_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第十条（节选）　市、县级人民政府自然资源部门应当将雨水年径流总量控制率等海绵城市建设控制性指标纳入项目规划条件和规划平面方案。
应为事项正反记录核对
-/
def check_437c84a13893_10 : Rule :=
  ⟨"市、县级人民政府自然资源部门", .duty, "将雨水年径流总量控制率等海绵城市建设控制性指标纳入项目规划条件和规划平面方案"⟩
theorem rule_437c84a13893_10 (e : Evidence) :
    (review check_437c84a13893_10 e = present check_437c84a13893_10.mode ↔ eligible check_437c84a13893_10 e ∧
      e.confirms check_437c84a13893_10.conduct = .yes ∧ e.refutes check_437c84a13893_10.conduct = .no) ∧
    (review check_437c84a13893_10 e = absent check_437c84a13893_10.mode ↔ eligible check_437c84a13893_10 e ∧
      e.confirms check_437c84a13893_10.conduct = .no ∧ e.refutes check_437c84a13893_10.conduct = .yes) ∧
    (review check_437c84a13893_10 e = .conflict ↔ eligible check_437c84a13893_10 e ∧
      e.confirms check_437c84a13893_10.conduct = .yes ∧ e.refutes check_437c84a13893_10.conduct = .yes) :=
  outcomes check_437c84a13893_10 e
example : tests check_437c84a13893_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第二十四条（节选）　鼓励、支持单位和个人对红色文化遗址进行修缮维护，红色文化遗址所在地的县级人民政府应当予以技术指导和资金扶持。
应为事项正反记录核对
-/
def check_7dbe70dc532a_24 : Rule :=
  ⟨"鼓励、支持单位和个人对红色文化遗址进行修缮维护，红色文化遗址所在地的县级人民政府", .duty, "予以技术指导和资金扶持"⟩
theorem rule_7dbe70dc532a_24 (e : Evidence) :
    (review check_7dbe70dc532a_24 e = present check_7dbe70dc532a_24.mode ↔ eligible check_7dbe70dc532a_24 e ∧
      e.confirms check_7dbe70dc532a_24.conduct = .yes ∧ e.refutes check_7dbe70dc532a_24.conduct = .no) ∧
    (review check_7dbe70dc532a_24 e = absent check_7dbe70dc532a_24.mode ↔ eligible check_7dbe70dc532a_24 e ∧
      e.confirms check_7dbe70dc532a_24.conduct = .no ∧ e.refutes check_7dbe70dc532a_24.conduct = .yes) ∧
    (review check_7dbe70dc532a_24 e = .conflict ↔ eligible check_7dbe70dc532a_24 e ∧
      e.confirms check_7dbe70dc532a_24.conduct = .yes ∧ e.refutes check_7dbe70dc532a_24.conduct = .yes) :=
  outcomes check_7dbe70dc532a_24 e
example : tests check_7dbe70dc532a_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
