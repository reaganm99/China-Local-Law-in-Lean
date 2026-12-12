import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第二十三条（节选）　行政机关工作人员在继续教育工作中侵害企业、事业单位和专业技术人员、管理人员合法权益的，由其所在单位或者上级主管部门按照有关规定给予行政处分。
机关承办候选逐项核对
-/
def check_3045d1dfb912_23 : Rule :=
  ⟨"行政机关工作人员在继续教育工作中侵害企业、事业单位和专业技术人员、管理人员合法权益的，", "其所在单位", "上级主管部门", "按照有关规定给予行政处分"⟩
theorem rule_3045d1dfb912_23 (e : Evidence) :
    review check_3045d1dfb912_23 e = .found ↔ (e check_3045d1dfb912_23).applicable = .yes ∧
      (documented check_3045d1dfb912_23 e check_3045d1dfb912_23.first ∨ documented check_3045d1dfb912_23 e check_3045d1dfb912_23.second) :=
  found_iff check_3045d1dfb912_23 e
example : tests check_3045d1dfb912_23 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第五十六条（节选）　市人民代表大会常务委员会组成人员、专门委员会成员的市人民代表大会代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会成员的职务相应撤销，由主席团或者市人民代表大会常务委员会予以公告。
机关承办候选逐项核对
-/
def check_afc2181346ad_56 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、专门委员会成员的市人民代表大会代表职务被原选举单位罢免的，其市人民代表大会常务委员会组成人员、专门委员会成员的职务相应撤销，", "主席团", "市人民代表大会常务委员会", "予以公告"⟩
theorem rule_afc2181346ad_56 (e : Evidence) :
    review check_afc2181346ad_56 e = .found ↔ (e check_afc2181346ad_56).applicable = .yes ∧
      (documented check_afc2181346ad_56 e check_afc2181346ad_56.first ∨ documented check_afc2181346ad_56 e check_afc2181346ad_56.second) :=
  found_iff check_afc2181346ad_56 e
example : tests check_afc2181346ad_56 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第五条（节选）　举行立法听证，由专门委员会或者常务委员会有关工作机构根据社会各方面的意见和工作需要提出建议，
机关承办候选逐项核对
-/
def check_e57897d929e7_5 : Rule :=
  ⟨"举行立法听证，", "专门委员会", "常务委员会有关工作机构", "根据社会各方面的意见和工作需要提出建议"⟩
theorem rule_e57897d929e7_5 (e : Evidence) :
    review check_e57897d929e7_5 e = .found ↔ (e check_e57897d929e7_5).applicable = .yes ∧
      (documented check_e57897d929e7_5 e check_e57897d929e7_5.first ∨ documented check_e57897d929e7_5 e check_e57897d929e7_5.second) :=
  found_iff check_e57897d929e7_5 e
example : tests check_e57897d929e7_5 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第二十八条（节选）　各级政府及有关部门及其工作人员违反本规定，未依法履行职责的，由本级人民政府或者所在单位责令改正；
机关承办候选逐项核对
-/
def check_6a6e1f1f0643_28 : Rule :=
  ⟨"各级政府及有关部门及其工作人员违反本规定，未依法履行职责的，", "本级人民政府", "所在单位", "责令改正"⟩
theorem rule_6a6e1f1f0643_28 (e : Evidence) :
    review check_6a6e1f1f0643_28 e = .found ↔ (e check_6a6e1f1f0643_28).applicable = .yes ∧
      (documented check_6a6e1f1f0643_28 e check_6a6e1f1f0643_28.first ∨ documented check_6a6e1f1f0643_28 e check_6a6e1f1f0643_28.second) :=
  found_iff check_6a6e1f1f0643_28 e
example : tests check_6a6e1f1f0643_28 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第二十八条（节选）　对直接关系人民群众切身利益、容易引发社会稳定问题等的重大决策，决策作出前应当由决策事项承办部门或者牵头部门组织进行评估，
机关承办候选逐项核对
-/
def check_28bde0b0a6f8_28 : Rule :=
  ⟨"对直接关系人民群众切身利益、容易引发社会稳定问题等的重大决策，决策作出前应当", "决策事项承办部门", "牵头部门", "组织进行评估"⟩
theorem rule_28bde0b0a6f8_28 (e : Evidence) :
    review check_28bde0b0a6f8_28 e = .found ↔ (e check_28bde0b0a6f8_28).applicable = .yes ∧
      (documented check_28bde0b0a6f8_28 e check_28bde0b0a6f8_28.first ∨ documented check_28bde0b0a6f8_28 e check_28bde0b0a6f8_28.second) :=
  found_iff check_28bde0b0a6f8_28 e
example : tests check_28bde0b0a6f8_28 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第三十八条（节选）　行政机关作为招标人进行招标活动，由上级行政机关或者监察机关实施监督。
机关承办候选逐项核对
-/
def check_ace1addfd1ec_38 : Rule :=
  ⟨"行政机关作为招标人进行招标活动，", "上级行政机关", "监察机关", "实施监督"⟩
theorem rule_ace1addfd1ec_38 (e : Evidence) :
    review check_ace1addfd1ec_38 e = .found ↔ (e check_ace1addfd1ec_38).applicable = .yes ∧
      (documented check_ace1addfd1ec_38 e check_ace1addfd1ec_38.first ∨ documented check_ace1addfd1ec_38 e check_ace1addfd1ec_38.second) :=
  found_iff check_ace1addfd1ec_38 e
example : tests check_ace1addfd1ec_38 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第三十二条（节选）　对负有直接责任的主管人员和其他责任人员由其所在单位或者上级主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_4f213ae6c14b_32 : Rule :=
  ⟨"对负有直接责任的主管人员和其他责任人员", "其所在单位", "上级主管部门", "给予行政处分"⟩
theorem rule_4f213ae6c14b_32 (e : Evidence) :
    review check_4f213ae6c14b_32 e = .found ↔ (e check_4f213ae6c14b_32).applicable = .yes ∧
      (documented check_4f213ae6c14b_32 e check_4f213ae6c14b_32.first ∨ documented check_4f213ae6c14b_32 e check_4f213ae6c14b_32.second) :=
  found_iff check_4f213ae6c14b_32 e
example : tests check_4f213ae6c14b_32 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
