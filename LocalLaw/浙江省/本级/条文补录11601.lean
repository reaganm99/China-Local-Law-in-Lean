import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第八条（节选）　捐赠人对捐赠的工程项目可以留名纪念；捐赠人单独捐赠的工程项目或者主要由捐赠人出资兴建的工程项目，可以由捐赠人提出工程项目的名称，由受赠人报县级以上人民政府批准。
报请批准或通过与结果记录
-/
def check_2e8ccd247d08_8 : Rule :=
  ⟨"捐赠人对捐赠的工程项目可以留名纪念；捐赠人单独捐赠的工程项目或者主要由捐赠人出资兴建的工程项目，可以由捐赠人提出工程项目的名称，由受赠人", "报", "县级以上人民政府", "批准", .approval⟩
theorem rule_2e8ccd247d08_8 (e : Evidence) :
    review check_2e8ccd247d08_8 e = .confirmed ↔ e.scope check_2e8ccd247d08_8.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_2e8ccd247d08_8.send = .yes ∧ e.recipient check_2e8ccd247d08_8.office = .yes ∧
      e.purpose check_2e8ccd247d08_8.act = .yes ∧ outcome check_2e8ccd247d08_8 e = .yes :=
  confirmed_iff check_2e8ccd247d08_8 e
example : tests check_2e8ccd247d08_8 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第三条（节选）　村民委员会的设立、撤销、范围调整，由乡、镇人民政府提出，经村民会议讨论同意，报县级人民政府批准。
报请批准或通过与结果记录
-/
def check_d911870738d1_3 : Rule :=
  ⟨"村民委员会的设立、撤销、范围调整，由乡、镇人民政府提出，经村民会议讨论同意，", "报", "县级人民政府", "批准", .approval⟩
theorem rule_d911870738d1_3 (e : Evidence) :
    review check_d911870738d1_3 e = .confirmed ↔ e.scope check_d911870738d1_3.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d911870738d1_3.send = .yes ∧ e.recipient check_d911870738d1_3.office = .yes ∧
      e.purpose check_d911870738d1_3.act = .yes ∧ outcome check_d911870738d1_3 e = .yes :=
  confirmed_iff check_d911870738d1_3 e
example : tests check_d911870738d1_3 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第六十条（节选）　内河通航水域，是指划有准七级以上航道的可供船舶航行的江、河、湖泊、水库、运河等水域，具体范围由海事管理机构、交通运输主管部门按照各自职责根据航道等级和保障通航安全等要求划定，报设区的市人民政府批准并公布。
报请批准或通过与结果记录
-/
def check_b99909327e05_60 : Rule :=
  ⟨"内河通航水域，是指划有准七级以上航道的可供船舶航行的江、河、湖泊、水库、运河等水域，具体范围由海事管理机构、交通运输主管部门按照各自职责根据航道等级和保障通航安全等要求划定，", "报", "设区的市人民政府", "批准", .approval⟩
theorem rule_b99909327e05_60 (e : Evidence) :
    review check_b99909327e05_60 e = .confirmed ↔ e.scope check_b99909327e05_60.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_b99909327e05_60.send = .yes ∧ e.recipient check_b99909327e05_60.office = .yes ∧
      e.purpose check_b99909327e05_60.act = .yes ∧ outcome check_b99909327e05_60 e = .yes :=
  confirmed_iff check_b99909327e05_60 e
example : tests check_b99909327e05_60 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第二十八条（节选）　大型水库、大型水闸、大型泵站、东苕溪右岸西险大塘、钱塘江北岸堤塘和南岸萧绍堤塘以及跨设区的市的水利工程管理范围和保护范围，由工程所在地设区的市或者县级人民政府根据本条例第二十七条的规定提出划定方案，经省水行政主管部门审核后，报省人民政府批准。
报请批准或通过与结果记录
-/
def check_5235ea733c1f_28 : Rule :=
  ⟨"大型水库、大型水闸、大型泵站、东苕溪右岸西险大塘、钱塘江北岸堤塘和南岸萧绍堤塘以及跨设区的市的水利工程管理范围和保护范围，由工程所在地设区的市或者县级人民政府根据本条例第二十七条的规定提出划定方案，经省水行政主管部门审核后，", "报", "省人民政府", "批准", .approval⟩
theorem rule_5235ea733c1f_28 (e : Evidence) :
    review check_5235ea733c1f_28 e = .confirmed ↔ e.scope check_5235ea733c1f_28.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_5235ea733c1f_28.send = .yes ∧ e.recipient check_5235ea733c1f_28.office = .yes ∧
      e.purpose check_5235ea733c1f_28.act = .yes ∧ outcome check_5235ea733c1f_28 e = .yes :=
  confirmed_iff check_5235ea733c1f_28 e
example : tests check_5235ea733c1f_28 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
