import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第六十条（节选）　法制委员会和有关专门委员会、常务委员会工作机构应当对报送备案的规章进行主动审查，根据需要组织开展专项审查。
应为事项正反记录核对
-/
def check_1da5582e4105_60 : Rule :=
  ⟨"法制委员会和有关专门委员会、常务委员会工作机构", .duty, "对报送备案的规章进行主动审查，根据需要组织开展专项审查"⟩
theorem rule_1da5582e4105_60 (e : Evidence) :
    (review check_1da5582e4105_60 e = present check_1da5582e4105_60.mode ↔ eligible check_1da5582e4105_60 e ∧
      e.confirms check_1da5582e4105_60.conduct = .yes ∧ e.refutes check_1da5582e4105_60.conduct = .no) ∧
    (review check_1da5582e4105_60 e = absent check_1da5582e4105_60.mode ↔ eligible check_1da5582e4105_60 e ∧
      e.confirms check_1da5582e4105_60.conduct = .no ∧ e.refutes check_1da5582e4105_60.conduct = .yes) ∧
    (review check_1da5582e4105_60 e = .conflict ↔ eligible check_1da5582e4105_60 e ∧
      e.confirms check_1da5582e4105_60.conduct = .yes ∧ e.refutes check_1da5582e4105_60.conduct = .yes) :=
  outcomes check_1da5582e4105_60 e
example : tests check_1da5582e4105_60 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第十六条（节选）　农村审计机构应当自审计结论、审计意见书生效之日起三个月内检查审计结论、审计意见书的执行情况。
应为事项正反记录核对
-/
def check_3e68379f5f17_16 : Rule :=
  ⟨"农村审计机构", .duty, "自审计结论、审计意见书生效之日起三个月内检查审计结论、审计意见书的执行情况"⟩
theorem rule_3e68379f5f17_16 (e : Evidence) :
    (review check_3e68379f5f17_16 e = present check_3e68379f5f17_16.mode ↔ eligible check_3e68379f5f17_16 e ∧
      e.confirms check_3e68379f5f17_16.conduct = .yes ∧ e.refutes check_3e68379f5f17_16.conduct = .no) ∧
    (review check_3e68379f5f17_16 e = absent check_3e68379f5f17_16.mode ↔ eligible check_3e68379f5f17_16 e ∧
      e.confirms check_3e68379f5f17_16.conduct = .no ∧ e.refutes check_3e68379f5f17_16.conduct = .yes) ∧
    (review check_3e68379f5f17_16 e = .conflict ↔ eligible check_3e68379f5f17_16 e ∧
      e.confirms check_3e68379f5f17_16.conduct = .yes ∧ e.refutes check_3e68379f5f17_16.conduct = .yes) :=
  outcomes check_3e68379f5f17_16 e
example : tests check_3e68379f5f17_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第二十七条（节选）　由村民委员会改为居民委员会后仍然保留农村集体经济性质的，可以参照本条例进行审计。
可选事项正反记录核对
-/
def check_3e68379f5f17_27 : Rule :=
  ⟨"由村民委员会改为居民委员会后仍然保留农村集体经济性质的，", .choice, "参照本条例进行审计"⟩
theorem rule_3e68379f5f17_27 (e : Evidence) :
    (review check_3e68379f5f17_27 e = present check_3e68379f5f17_27.mode ↔ eligible check_3e68379f5f17_27 e ∧
      e.confirms check_3e68379f5f17_27.conduct = .yes ∧ e.refutes check_3e68379f5f17_27.conduct = .no) ∧
    (review check_3e68379f5f17_27 e = absent check_3e68379f5f17_27.mode ↔ eligible check_3e68379f5f17_27 e ∧
      e.confirms check_3e68379f5f17_27.conduct = .no ∧ e.refutes check_3e68379f5f17_27.conduct = .yes) ∧
    (review check_3e68379f5f17_27 e = .conflict ↔ eligible check_3e68379f5f17_27 e ∧
      e.confirms check_3e68379f5f17_27.conduct = .yes ∧ e.refutes check_3e68379f5f17_27.conduct = .yes) :=
  outcomes check_3e68379f5f17_27 e
example : tests check_3e68379f5f17_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第十九条（节选）　兴建侨捐工程，受赠单位应当与捐赠人签订捐赠协议。
应为事项正反记录核对
-/
def check_0d49b7259674_19 : Rule :=
  ⟨"兴建侨捐工程，受赠单位", .duty, "与捐赠人签订捐赠协议"⟩
theorem rule_0d49b7259674_19 (e : Evidence) :
    (review check_0d49b7259674_19 e = present check_0d49b7259674_19.mode ↔ eligible check_0d49b7259674_19 e ∧
      e.confirms check_0d49b7259674_19.conduct = .yes ∧ e.refutes check_0d49b7259674_19.conduct = .no) ∧
    (review check_0d49b7259674_19 e = absent check_0d49b7259674_19.mode ↔ eligible check_0d49b7259674_19 e ∧
      e.confirms check_0d49b7259674_19.conduct = .no ∧ e.refutes check_0d49b7259674_19.conduct = .yes) ∧
    (review check_0d49b7259674_19 e = .conflict ↔ eligible check_0d49b7259674_19 e ∧
      e.confirms check_0d49b7259674_19.conduct = .yes ∧ e.refutes check_0d49b7259674_19.conduct = .yes) :=
  outcomes check_0d49b7259674_19 e
example : tests check_0d49b7259674_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第十八条（节选）　因公共利益或者国家安全的需要，原批准用海的人民政府可以依法收回海域使用权。
可选事项正反记录核对
-/
def check_f2cb1e6fbf80_18 : Rule :=
  ⟨"因公共利益或者国家安全的需要，原批准用海的人民政府", .choice, "依法收回海域使用权"⟩
theorem rule_f2cb1e6fbf80_18 (e : Evidence) :
    (review check_f2cb1e6fbf80_18 e = present check_f2cb1e6fbf80_18.mode ↔ eligible check_f2cb1e6fbf80_18 e ∧
      e.confirms check_f2cb1e6fbf80_18.conduct = .yes ∧ e.refutes check_f2cb1e6fbf80_18.conduct = .no) ∧
    (review check_f2cb1e6fbf80_18 e = absent check_f2cb1e6fbf80_18.mode ↔ eligible check_f2cb1e6fbf80_18 e ∧
      e.confirms check_f2cb1e6fbf80_18.conduct = .no ∧ e.refutes check_f2cb1e6fbf80_18.conduct = .yes) ∧
    (review check_f2cb1e6fbf80_18 e = .conflict ↔ eligible check_f2cb1e6fbf80_18 e ∧
      e.confirms check_f2cb1e6fbf80_18.conduct = .yes ∧ e.refutes check_f2cb1e6fbf80_18.conduct = .yes) :=
  outcomes check_f2cb1e6fbf80_18 e
example : tests check_f2cb1e6fbf80_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第三十三条（节选）　港口主管部门应当督促港口、码头配备与其装卸货物种类和吞吐能力相适应的污染物接收设施，或者与第三方有资质的船舶服务企业签订协议提供相关服务。
应为事项正反记录核对
-/
def check_993539fdd7ec_33 : Rule :=
  ⟨"港口主管部门", .duty, "督促港口、码头配备与其装卸货物种类和吞吐能力相适应的污染物接收设施，或者与第三方有资质的船舶服务企业签订协议提供相关服务"⟩
theorem rule_993539fdd7ec_33 (e : Evidence) :
    (review check_993539fdd7ec_33 e = present check_993539fdd7ec_33.mode ↔ eligible check_993539fdd7ec_33 e ∧
      e.confirms check_993539fdd7ec_33.conduct = .yes ∧ e.refutes check_993539fdd7ec_33.conduct = .no) ∧
    (review check_993539fdd7ec_33 e = absent check_993539fdd7ec_33.mode ↔ eligible check_993539fdd7ec_33 e ∧
      e.confirms check_993539fdd7ec_33.conduct = .no ∧ e.refutes check_993539fdd7ec_33.conduct = .yes) ∧
    (review check_993539fdd7ec_33 e = .conflict ↔ eligible check_993539fdd7ec_33 e ∧
      e.confirms check_993539fdd7ec_33.conduct = .yes ∧ e.refutes check_993539fdd7ec_33.conduct = .yes) :=
  outcomes check_993539fdd7ec_33 e
example : tests check_993539fdd7ec_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第四十三条（节选）　从事服装干洗、机动车维修等服务活动的经营者，应当按照国家有关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，防止影响周边环境。
应为事项正反记录核对
-/
def check_993539fdd7ec_43 : Rule :=
  ⟨"从事服装干洗、机动车维修等服务活动的经营者，", .duty, "按照国家有关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，防止影响周边环境"⟩
theorem rule_993539fdd7ec_43 (e : Evidence) :
    (review check_993539fdd7ec_43 e = present check_993539fdd7ec_43.mode ↔ eligible check_993539fdd7ec_43 e ∧
      e.confirms check_993539fdd7ec_43.conduct = .yes ∧ e.refutes check_993539fdd7ec_43.conduct = .no) ∧
    (review check_993539fdd7ec_43 e = absent check_993539fdd7ec_43.mode ↔ eligible check_993539fdd7ec_43 e ∧
      e.confirms check_993539fdd7ec_43.conduct = .no ∧ e.refutes check_993539fdd7ec_43.conduct = .yes) ∧
    (review check_993539fdd7ec_43 e = .conflict ↔ eligible check_993539fdd7ec_43 e ∧
      e.confirms check_993539fdd7ec_43.conduct = .yes ∧ e.refutes check_993539fdd7ec_43.conduct = .yes) :=
  outcomes check_993539fdd7ec_43 e
example : tests check_993539fdd7ec_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
