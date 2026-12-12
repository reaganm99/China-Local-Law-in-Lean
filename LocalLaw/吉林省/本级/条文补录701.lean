import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第十条（节选）　县级以上人民政府发展改革、财政、科学技术、工业和信息化等有关部门应当对提升企业核心竞争力、推进产业结构优化升级、促进经济发展、保护生态环境、保障公众身体健康和生命安全等重大专利实施及专利技术引进项目给予政策、资金支持。
县级以上职责
-/
def check_8ba98cc32898_10 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、财政、科学技术、工业和信息化等有关部门", "对提升企业核心竞争力、推进产业结构优化升级、促进经济发展、保护生态环境、保障公众身体健康和生命安全等重大专利实施及专利技术引进项目给予政策、资金支持", false⟩
theorem rule_8ba98cc32898_10 (xs : List Entry) :
    review check_8ba98cc32898_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ba98cc32898_10 x :=
  witness _ _
example : tests check_8ba98cc32898_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文节选
第十八条（节选）　县级以上人民政府有关部门应当支持企业建立专家工作站，在重点产业、重大项目和具有竞争优势的领域，培养、引进专利相关人才和团队。
县级以上职责
-/
def check_8ba98cc32898_18 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "支持企业建立专家工作站，在重点产业、重大项目和具有竞争优势的领域，培养、引进专利相关人才和团队", false⟩
theorem rule_8ba98cc32898_18 (xs : List Entry) :
    review check_8ba98cc32898_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ba98cc32898_18 x :=
  witness _ _
example : tests check_8ba98cc32898_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第十八条（节选）　县级以上人民政府中医药主管部门应当在医疗机构中推广中医治未病技术方法。
县级以上职责
-/
def check_e13ee705a9d1_18 : Rule := ⟨.countyUp, "县级以上人民政府中医药主管部门", "在医疗机构中推广中医治未病技术方法", false⟩
theorem rule_e13ee705a9d1_18 (xs : List Entry) :
    review check_e13ee705a9d1_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e13ee705a9d1_18 x :=
  witness _ _
example : tests check_e13ee705a9d1_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第二十九条（节选）　各级人民政府应当加强农产品质量安全监管，严格执行国家规定的农产品质量安全标准，推动构建覆盖广、数字化、可追溯的农产品质量安全监管体系。
各级职责
-/
def check_445e192f3103_29 : Rule := ⟨.localLevels, "各级人民政府", "加强农产品质量安全监管，严格执行国家规定的农产品质量安全标准，推动构建覆盖广、数字化、可追溯的农产品质量安全监管体系", false⟩
theorem rule_445e192f3103_29 (xs : List Entry) :
    review check_445e192f3103_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_445e192f3103_29 x :=
  witness _ _
example : tests check_445e192f3103_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第三十条（节选）　县级以上人民政府应当鼓励生产经营者加强品牌建设，引导生产经营者申请商标和专利、申报地理标志认证，加强知识产权保护。
县级以上职责
-/
def check_445e192f3103_30 : Rule := ⟨.countyUp, "县级以上人民政府", "鼓励生产经营者加强品牌建设，引导生产经营者申请商标和专利、申报地理标志认证，加强知识产权保护", false⟩
theorem rule_445e192f3103_30 (xs : List Entry) :
    review check_445e192f3103_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_445e192f3103_30 x :=
  witness _ _
example : tests check_445e192f3103_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第四十七条（节选）　县级以上人民政府应当采取与高等学校、职业学校、科研机构合作共建等方式，建立健全农业科研人才、农业技术推广人才培训体系，加强农业科技人才培养。
县级以上职责
-/
def check_445e192f3103_47 : Rule := ⟨.countyUp, "县级以上人民政府", "采取与高等学校、职业学校、科研机构合作共建等方式，建立健全农业科研人才、农业技术推广人才培训体系，加强农业科技人才培养", false⟩
theorem rule_445e192f3103_47 (xs : List Entry) :
    review check_445e192f3103_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_445e192f3103_47 x :=
  witness _ _
example : tests check_445e192f3103_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第四十八条（节选）　各级人民政府应当组织开展文明村镇、星级文明户、文明家庭等群众性精神文明创建活动，评选最美人物、身边好人、新乡贤等道德模范典型，发挥精神文明榜样和典型的引领示范作用。
各级职责
-/
def check_445e192f3103_48 : Rule := ⟨.localLevels, "各级人民政府", "组织开展文明村镇、星级文明户、文明家庭等群众性精神文明创建活动，评选最美人物、身边好人、新乡贤等道德模范典型，发挥精神文明榜样和典型的引领示范作用", false⟩
theorem rule_445e192f3103_48 (xs : List Entry) :
    review check_445e192f3103_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_445e192f3103_48 x :=
  witness _ _
example : tests check_445e192f3103_48 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第七十八条（节选）　县级以上人民政府应当优化乡村营商环境，鼓励和引导社会资本投向乡村，落实和完善融资信贷、配套设施建设补助、税费减免等扶持政策。
县级以上职责
-/
def check_445e192f3103_78 : Rule := ⟨.countyUp, "县级以上人民政府", "优化乡村营商环境，鼓励和引导社会资本投向乡村，落实和完善融资信贷、配套设施建设补助、税费减免等扶持政策", false⟩
theorem rule_445e192f3103_78 (xs : List Entry) :
    review check_445e192f3103_78 xs = .conflict ↔ ∃ x ∈ xs, contrary check_445e192f3103_78 x :=
  witness _ _
example : tests check_445e192f3103_78 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第八十一条（节选）　县级以上人民政府应当依法盘活农村存量建设用地，支持利用收储农村闲置建设用地发展农村新产业新业态。
县级以上职责
-/
def check_445e192f3103_81 : Rule := ⟨.countyUp, "县级以上人民政府", "依法盘活农村存量建设用地，支持利用收储农村闲置建设用地发展农村新产业新业态", false⟩
theorem rule_445e192f3103_81 (xs : List Entry) :
    review check_445e192f3103_81 xs = .conflict ↔ ∃ x ∈ xs, contrary check_445e192f3103_81 x :=
  witness _ _
example : tests check_445e192f3103_81 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第八十四条（节选）　县级以上地方人民政府应当对本行政区域内乡村振兴战略实施情况进行评估。
县级以上职责
-/
def check_445e192f3103_84 : Rule := ⟨.countyUp, "县级以上地方人民政府", "对本行政区域内乡村振兴战略实施情况进行评估", false⟩
theorem rule_445e192f3103_84 (xs : List Entry) :
    review check_445e192f3103_84 xs = .conflict ↔ ∃ x ∈ xs, contrary check_445e192f3103_84 x :=
  witness _ _
example : tests check_445e192f3103_84 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第五条（节选）　乡镇人民政府和街道办事处应当加强行政执法能力建设，按照国家和省有关规定，组建综合行政执法队伍，以乡镇人民政府、街道办事处名义依法开展行政执法工作。
乡镇和街道职责
-/
def check_d04c90d55be5_5 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "加强行政执法能力建设，按照国家和省有关规定，组建综合行政执法队伍，以乡镇人民政府、街道办事处名义依法开展行政执法工作", false⟩
theorem rule_d04c90d55be5_5 (xs : List Entry) :
    review check_d04c90d55be5_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d04c90d55be5_5 x :=
  witness _ _
example : tests check_d04c90d55be5_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第十条（节选）　乡镇人民政府和街道办事处应当根据基层实际情况，将乡镇和街道综合行政执法事项纳入本乡镇和街道基本履职事项清单管理，按照规定程序向社会公布。
乡镇和街道职责
-/
def check_d04c90d55be5_10 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "根据基层实际情况，将乡镇和街道综合行政执法事项纳入本乡镇和街道基本履职事项清单管理，按照规定程序向社会公布", false⟩
theorem rule_d04c90d55be5_10 (xs : List Entry) :
    review check_d04c90d55be5_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d04c90d55be5_10 x :=
  witness _ _
example : tests check_d04c90d55be5_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第十六条（节选）　乡镇人民政府和街道办事处应当健全法制审核工作机制，配备法制审核人员。
乡镇和街道职责
-/
def check_d04c90d55be5_16 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "健全法制审核工作机制，配备法制审核人员", false⟩
theorem rule_d04c90d55be5_16 (xs : List Entry) :
    review check_d04c90d55be5_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d04c90d55be5_16 x :=
  witness _ _
example : tests check_d04c90d55be5_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第二十条（节选）　乡镇人民政府和街道办事处应当根据本地区实际，加强食品药品、公共卫生、安全生产、交通运输等关系群众切身利益的重点领域执法，依法惩处涉及公民生命健康安全和社会公共安全等违法行为。
乡镇和街道职责
-/
def check_d04c90d55be5_20 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "根据本地区实际，加强食品药品、公共卫生、安全生产、交通运输等关系群众切身利益的重点领域执法，依法惩处涉及公民生命健康安全和社会公共安全等违法行为", false⟩
theorem rule_d04c90d55be5_20 (xs : List Entry) :
    review check_d04c90d55be5_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d04c90d55be5_20 x :=
  witness _ _
example : tests check_d04c90d55be5_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第二十五条（节选）　乡镇人民政府和街道办事处应当按照规定的范围和程序，依法组织听证。
乡镇和街道职责
-/
def check_d04c90d55be5_25 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "按照规定的范围和程序，依法组织听证", false⟩
theorem rule_d04c90d55be5_25 (xs : List Entry) :
    review check_d04c90d55be5_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d04c90d55be5_25 x :=
  witness _ _
example : tests check_d04c90d55be5_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第二十八条（节选）　乡镇人民政府和街道办事处应当使用国务院部门制定的行政执法文书或者省人民政府司法行政部门制定的乡镇和街道综合行政执法文书。
乡镇和街道职责
-/
def check_d04c90d55be5_28 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "使用国务院部门制定的行政执法文书或者省人民政府司法行政部门制定的乡镇和街道综合行政执法文书", false⟩
theorem rule_d04c90d55be5_28 (xs : List Entry) :
    review check_d04c90d55be5_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d04c90d55be5_28 x :=
  witness _ _
example : tests check_d04c90d55be5_28 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第二十九条（节选）　乡镇人民政府和街道办事处应当建立行政执法案卷管理制度，明确执法案卷标准，将行政执法相关文书、证据材料以及电子文件、电子数据等，按照规定立卷归档。
乡镇和街道职责
-/
def check_d04c90d55be5_29 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "建立行政执法案卷管理制度，明确执法案卷标准，将行政执法相关文书、证据材料以及电子文件、电子数据等，按照规定立卷归档", false⟩
theorem rule_d04c90d55be5_29 (xs : List Entry) :
    review check_d04c90d55be5_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d04c90d55be5_29 x :=
  witness _ _
example : tests check_d04c90d55be5_29 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第三十六条（节选）　乡镇人民政府和街道办事处应当根据执法职责、工作要求和行政执法人员情况，完善内部交流和执法协助机制，提升综合行政执法能力。
乡镇和街道职责
-/
def check_d04c90d55be5_36 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "根据执法职责、工作要求和行政执法人员情况，完善内部交流和执法协助机制，提升综合行政执法能力", false⟩
theorem rule_d04c90d55be5_36 (xs : List Entry) :
    review check_d04c90d55be5_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d04c90d55be5_36 x :=
  witness _ _
example : tests check_d04c90d55be5_36 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第四十九条（节选）　乡镇人民政府和街道办事处应当建立举报、投诉制度，向社会公布举报投诉电话或者其他监督方式，畅通监督渠道，及时受理和依法处理公民、法人或者其他组织对违反行政管理行为的举报、投诉。
乡镇和街道职责
-/
def check_d04c90d55be5_49 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "建立举报、投诉制度，向社会公布举报投诉电话或者其他监督方式，畅通监督渠道，及时受理和依法处理公民、法人或者其他组织对违反行政管理行为的举报、投诉", false⟩
theorem rule_d04c90d55be5_49 (xs : List Entry) :
    review check_d04c90d55be5_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d04c90d55be5_49 x :=
  witness _ _
example : tests check_d04c90d55be5_49 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第十条（节选）　县级以上人民政府应当根据本区域实际，加强本土人才培养，健全本土人才培育体系，支持本土人才创业创新，为留住用好本土人才提供服务保障。
县级以上职责
-/
def check_50c38a60dc92_10 : Rule := ⟨.countyUp, "县级以上人民政府", "根据本区域实际，加强本土人才培养，健全本土人才培育体系，支持本土人才创业创新，为留住用好本土人才提供服务保障", false⟩
theorem rule_50c38a60dc92_10 (xs : List Entry) :
    review check_50c38a60dc92_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_50c38a60dc92_10 x :=
  witness _ _
example : tests check_50c38a60dc92_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第二十四条（节选）　县级以上人民政府及有关部门应当采取有效措施，加强对招标投标和政府采购的全过程监管、全领域监管及信用监管。
县级以上职责
-/
def check_f3f86511181f_24 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "采取有效措施，加强对招标投标和政府采购的全过程监管、全领域监管及信用监管", false⟩
theorem rule_f3f86511181f_24 (xs : List Entry) :
    review check_f3f86511181f_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3f86511181f_24 x :=
  witness _ _
example : tests check_f3f86511181f_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第五十条（节选）　各级人民政府和有关部门应当建立畅通有效的政企沟通机制，及时听取经营主体的反映和诉求，并依法帮助解决经营主体生产经营中遇到的困难和问题。
各级职责
-/
def check_f3f86511181f_50 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "建立畅通有效的政企沟通机制，及时听取经营主体的反映和诉求，并依法帮助解决经营主体生产经营中遇到的困难和问题", false⟩
theorem rule_f3f86511181f_50 (xs : List Entry) :
    review check_f3f86511181f_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3f86511181f_50 x :=
  witness _ _
example : tests check_f3f86511181f_50 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第七十二条（节选）　任何单位和个人不得违法对外商投资设置准入限制或者歧视性条件。
普遍禁止
-/
def check_f3f86511181f_72 : Rule := ⟨.publicActors, "任何单位和个人", "违法对外商投资设置准入限制或者歧视性条件", true⟩
theorem rule_f3f86511181f_72 (xs : List Entry) :
    review check_f3f86511181f_72 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3f86511181f_72 x :=
  witness _ _
example : tests check_f3f86511181f_72 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第三十七条（节选）　县级以上人民政府有关部门应当为中小企业开展电子商务提供有关政策支持、信息咨询和技术指导服务。
县级以上职责
-/
def check_29f2b5dcb97a_37 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "为中小企业开展电子商务提供有关政策支持、信息咨询和技术指导服务", false⟩
theorem rule_29f2b5dcb97a_37 (xs : List Entry) :
    review check_29f2b5dcb97a_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29f2b5dcb97a_37 x :=
  witness _ _
example : tests check_29f2b5dcb97a_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文节选
第二十九条（节选）　县级以上人民政府市场监督管理部门应当加强对保健用品广告监管，及时查处广告违法行为。
县级以上职责
-/
def check_ab354f853351_29 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理部门", "加强对保健用品广告监管，及时查处广告违法行为", false⟩
theorem rule_ab354f853351_29 (xs : List Entry) :
    review check_ab354f853351_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab354f853351_29 x :=
  witness _ _
example : tests check_ab354f853351_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第五条（节选）　县级以上人民政府及其体育主管部门应当加强对全民健身的科学研究，发掘、整理民族、民间传统健身项目，开发适合本地特点的全民健身项目，开展具有本地特色的全民健身活动，推广科学的健身方法。
县级以上职责
-/
def check_1924b68527be_5 : Rule := ⟨.countyUp, "县级以上人民政府及其体育主管部门", "加强对全民健身的科学研究，发掘、整理民族、民间传统健身项目，开发适合本地特点的全民健身项目，开展具有本地特色的全民健身活动，推广科学的健身方法", false⟩
theorem rule_1924b68527be_5 (xs : List Entry) :
    review check_1924b68527be_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1924b68527be_5 x :=
  witness _ _
example : tests check_1924b68527be_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第六条（节选）　社区居民委员会、村民委员会应当协助政府和有关部门做好全民健身工作，为辖区内的单位、组织和公民参与健身活动提供服务。
村居委员会职责
-/
def check_1924b68527be_6 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "协助政府和有关部门做好全民健身工作，为辖区内的单位、组织和公民参与健身活动提供服务", false⟩
theorem rule_1924b68527be_6 (xs : List Entry) :
    review check_1924b68527be_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1924b68527be_6 x :=
  witness _ _
example : tests check_1924b68527be_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第三十一条（节选）　县级以上人民政府体育主管部门应当根据国家有关规定和本地区实际，制定本行政区域的国民体质监测方案，并会同统计、教育、卫生等部门组织实施，定期向社会公布监测结果。
县级以上职责
-/
def check_1924b68527be_31 : Rule := ⟨.countyUp, "县级以上人民政府体育主管部门", "根据国家有关规定和本地区实际，制定本行政区域的国民体质监测方案，并会同统计、教育、卫生等部门组织实施，定期向社会公布监测结果", false⟩
theorem rule_1924b68527be_31 (xs : List Entry) :
    review check_1924b68527be_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1924b68527be_31 x :=
  witness _ _
example : tests check_1924b68527be_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第三十三条（节选）　县级以上人民政府体育主管部门应当根据国家制定的社会体育指导员技术等级制度的要求，有计划地开展社会体育指导员培训工作。
县级以上职责
-/
def check_1924b68527be_33 : Rule := ⟨.countyUp, "县级以上人民政府体育主管部门", "根据国家制定的社会体育指导员技术等级制度的要求，有计划地开展社会体育指导员培训工作", false⟩
theorem rule_1924b68527be_33 (xs : List Entry) :
    review check_1924b68527be_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1924b68527be_33 x :=
  witness _ _
example : tests check_1924b68527be_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第三十八条（节选）　县级以上人民政府应当对向公众开放体育健身设施的学校给予支持，为其办理有关责任保险。
县级以上职责
-/
def check_1924b68527be_38 : Rule := ⟨.countyUp, "县级以上人民政府", "对向公众开放体育健身设施的学校给予支持，为其办理有关责任保险", false⟩
theorem rule_1924b68527be_38 (xs : List Entry) :
    review check_1924b68527be_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1924b68527be_38 x :=
  witness _ _
example : tests check_1924b68527be_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第十三条（节选）　县级以上人民政府新闻出版广电部门应当对志愿者和阅读推广人提供免费的全民阅读培训服务。
县级以上职责
-/
def check_e2c4a707c4fe_13 : Rule := ⟨.countyUp, "县级以上人民政府新闻出版广电部门", "对志愿者和阅读推广人提供免费的全民阅读培训服务", false⟩
theorem rule_e2c4a707c4fe_13 (xs : List Entry) :
    review check_e2c4a707c4fe_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2c4a707c4fe_13 x :=
  witness _ _
example : tests check_e2c4a707c4fe_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第二十五条（节选）　村民委员会、居民委员会应当加强对农家书屋、社区书屋的管理，明确日常管理和维护责任人，按照规定用途使用全民阅读经费和物资。
村居委员会职责
-/
def check_e2c4a707c4fe_25 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强对农家书屋、社区书屋的管理，明确日常管理和维护责任人，按照规定用途使用全民阅读经费和物资", false⟩
theorem rule_e2c4a707c4fe_25 (xs : List Entry) :
    review check_e2c4a707c4fe_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2c4a707c4fe_25 x :=
  witness _ _
example : tests check_e2c4a707c4fe_25 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第三条（节选）　村（居）民委员会应当根据村（居）民的实际文化需求，依托基层综合性文化服务中心设施设备，组织开展群众性文化体育活动，协助当地人民政府有关部门开展公共文化服务相关工作。
村居委员会职责
-/
def check_46c110c3a547_3 : Rule := ⟨.committees, "村（居）民委员会", "根据村（居）民的实际文化需求，依托基层综合性文化服务中心设施设备，组织开展群众性文化体育活动，协助当地人民政府有关部门开展公共文化服务相关工作", false⟩
theorem rule_46c110c3a547_3 (xs : List Entry) :
    review check_46c110c3a547_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_46c110c3a547_3 x :=
  witness _ _
example : tests check_46c110c3a547_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第十五条（节选）　各级人民政府应当将公路建设质量纳入绩效管理考评工作。
各级职责
-/
def check_7a7bb120f123_15 : Rule := ⟨.localLevels, "各级人民政府", "将公路建设质量纳入绩效管理考评工作", false⟩
theorem rule_7a7bb120f123_15 (xs : List Entry) :
    review check_7a7bb120f123_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7a7bb120f123_15 x :=
  witness _ _
example : tests check_7a7bb120f123_15 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第六条（节选）　村民委员会、居民委员会应当发挥基层群众性自治组织功能，协助做好养老服务工作。
村居委员会职责
-/
def check_7b8e5a0b6768_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众性自治组织功能，协助做好养老服务工作", false⟩
theorem rule_7b8e5a0b6768_6 (xs : List Entry) :
    review check_7b8e5a0b6768_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b8e5a0b6768_6 x :=
  witness _ _
example : tests check_7b8e5a0b6768_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第五十七条（节选）　县级以上人民政府应当帮助养老服务机构拓展融资渠道，支持利用多层次资本市场开展股权融资和债券融资。
县级以上职责
-/
def check_7b8e5a0b6768_57 : Rule := ⟨.countyUp, "县级以上人民政府", "帮助养老服务机构拓展融资渠道，支持利用多层次资本市场开展股权融资和债券融资", false⟩
theorem rule_7b8e5a0b6768_57 (xs : List Entry) :
    review check_7b8e5a0b6768_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b8e5a0b6768_57 x :=
  witness _ _
example : tests check_7b8e5a0b6768_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第六十三条（节选）　县级以上人民政府及有关部门应当建立老年人状况统计调查、养老服务监测分析与发展评价、养老产业发展统计调查制度，推动养老服务对象信息、服务保障信息统一归集、互认和开放共享，做好辖区内老年人、养老服务机构和养老从业人员基本信息统计、调查，科学确定老年人养老服务需求类型和照料护理等级，促进养老服务供需精准对接。
县级以上职责
-/
def check_7b8e5a0b6768_63 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "建立老年人状况统计调查、养老服务监测分析与发展评价、养老产业发展统计调查制度，推动养老服务对象信息、服务保障信息统一归集、互认和开放共享，做好辖区内老年人、养老服务机构和养老从业人员基本信息统计、调查，科学确定老年人养老服务需求类型和照料护理等级，促进养老服务供需精准对接", false⟩
theorem rule_7b8e5a0b6768_63 (xs : List Entry) :
    review check_7b8e5a0b6768_63 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b8e5a0b6768_63 x :=
  witness _ _
example : tests check_7b8e5a0b6768_63 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第三十四条（节选）　任何单位和个人不得伪造、变造、买卖或者使用伪造、变造、买卖的拖拉机、联合收割机号牌、行驶证、驾驶证、登记证书。
普遍禁止
-/
def check_5659c0141131_34 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、变造、买卖或者使用伪造、变造、买卖的拖拉机、联合收割机号牌、行驶证、驾驶证、登记证书", true⟩
theorem rule_5659c0141131_34 (xs : List Entry) :
    review check_5659c0141131_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5659c0141131_34 x :=
  witness _ _
example : tests check_5659c0141131_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第四十三条（节选）　县级以上人民政府农业农村主管部门和市场监督管理、公安等部门应当加强对种子市场监督管理的协调配合，建立和完善种子执法联动机制，严厉打击违法生产经营种子、侵犯植物新品种权等行为，维护公平竞争的市场秩序。
县级以上职责
-/
def check_77ac511e913e_43 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门和市场监督管理、公安等部门", "加强对种子市场监督管理的协调配合，建立和完善种子执法联动机制，严厉打击违法生产经营种子、侵犯植物新品种权等行为，维护公平竞争的市场秩序", false⟩
theorem rule_77ac511e913e_43 (xs : List Entry) :
    review check_77ac511e913e_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_77ac511e913e_43 x :=
  witness _ _
example : tests check_77ac511e913e_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第三十条（节选）　任何单位和个人不得挤占、挪用和截留。
普遍禁止
-/
def check_2bc483dbde76_30 : Rule := ⟨.publicActors, "任何单位和个人", "挤占、挪用和截留", true⟩
theorem rule_2bc483dbde76_30 (xs : List Entry) :
    review check_2bc483dbde76_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2bc483dbde76_30 x :=
  witness _ _
example : tests check_2bc483dbde76_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第七条（节选）　县级以上地方人民政府应当向承包方颁发土地承包经营权证或者林权证等证书，予以确认。
县级以上职责
-/
def check_a225ee1f527c_7 : Rule := ⟨.countyUp, "县级以上地方人民政府", "向承包方颁发土地承包经营权证或者林权证等证书，予以确认", false⟩
theorem rule_a225ee1f527c_7 (xs : List Entry) :
    review check_a225ee1f527c_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a225ee1f527c_7 x :=
  witness _ _
example : tests check_a225ee1f527c_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第四十条（节选）　任何单位和个人不得采取虚报、隐瞒、伪造等不正当手段，通过扶贫开发项目骗取农村扶贫开发优惠政策或者农村扶贫开发资金、物资。
普遍禁止
-/
def check_60469e0e59da_40 : Rule := ⟨.publicActors, "任何单位和个人", "采取虚报、隐瞒、伪造等不正当手段，通过扶贫开发项目骗取农村扶贫开发优惠政策或者农村扶贫开发资金、物资", true⟩
theorem rule_60469e0e59da_40 (xs : List Entry) :
    review check_60469e0e59da_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60469e0e59da_40 x :=
  witness _ _
example : tests check_60469e0e59da_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第四十六条（节选）　县级以上人民政府审计、财政、农村扶贫开发等部门应当依法对农村扶贫开发资金使用和扶贫开发项目管理等情况进行审计和监督。
县级以上职责
-/
def check_60469e0e59da_46 : Rule := ⟨.countyUp, "县级以上人民政府审计、财政、农村扶贫开发等部门", "依法对农村扶贫开发资金使用和扶贫开发项目管理等情况进行审计和监督", false⟩
theorem rule_60469e0e59da_46 (xs : List Entry) :
    review check_60469e0e59da_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60469e0e59da_46 x :=
  witness _ _
example : tests check_60469e0e59da_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第二十一条（节选）　县级以上人民政府审计、农业农村、财政等有关部门应当依法对农民专业合作社接受的财政补助资金进行监督管理。
县级以上职责
-/
def check_9b3e29d2d188_21 : Rule := ⟨.countyUp, "县级以上人民政府审计、农业农村、财政等有关部门", "依法对农民专业合作社接受的财政补助资金进行监督管理", false⟩
theorem rule_9b3e29d2d188_21 (xs : List Entry) :
    review check_9b3e29d2d188_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9b3e29d2d188_21 x :=
  witness _ _
example : tests check_9b3e29d2d188_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第三十三条（节选）　县级以上人民政府应当鼓励和支持大专院校、科研机构或者科技人员与农民专业合作社开展技术合作，提供农业科技示范和推广服务。
县级以上职责
-/
def check_9b3e29d2d188_33 : Rule := ⟨.countyUp, "县级以上人民政府", "鼓励和支持大专院校、科研机构或者科技人员与农民专业合作社开展技术合作，提供农业科技示范和推广服务", false⟩
theorem rule_9b3e29d2d188_33 (xs : List Entry) :
    review check_9b3e29d2d188_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9b3e29d2d188_33 x :=
  witness _ _
example : tests check_9b3e29d2d188_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第三十七条（节选）　县级以上人民政府商务、农业农村等有关部门应当帮助具备条件的农民专业合作社搭建农商对接、产销衔接平台，兴办农产品加工业、农产品专营店，拓展农产品新型流通渠道，支持具备产品出口条件的农民专业合作社拓展国际市场。
县级以上职责
-/
def check_9b3e29d2d188_37 : Rule := ⟨.countyUp, "县级以上人民政府商务、农业农村等有关部门", "帮助具备条件的农民专业合作社搭建农商对接、产销衔接平台，兴办农产品加工业、农产品专营店，拓展农产品新型流通渠道，支持具备产品出口条件的农民专业合作社拓展国际市场", false⟩
theorem rule_9b3e29d2d188_37 (xs : List Entry) :
    review check_9b3e29d2d188_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9b3e29d2d188_37 x :=
  witness _ _
example : tests check_9b3e29d2d188_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第二十条（节选）　县级以上人民政府文物、公安、民政、自然资源、住房和城乡建设、交通运输等部门应当将重要的博物馆标识纳入路标、路牌、公共交通、地图、卫星导航等城市标识系统。
县级以上职责
-/
def check_c585ace03d55_20 : Rule := ⟨.countyUp, "县级以上人民政府文物、公安、民政、自然资源、住房和城乡建设、交通运输等部门", "将重要的博物馆标识纳入路标、路牌、公共交通、地图、卫星导航等城市标识系统", false⟩
theorem rule_c585ace03d55_20 (xs : List Entry) :
    review check_c585ace03d55_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c585ace03d55_20 x :=
  witness _ _
example : tests check_c585ace03d55_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第二十五条（节选）　县级以上人民政府文物主管部门应当定期公布博物馆名录。
县级以上职责
-/
def check_c585ace03d55_25 : Rule := ⟨.countyUp, "县级以上人民政府文物主管部门", "定期公布博物馆名录", false⟩
theorem rule_c585ace03d55_25 (xs : List Entry) :
    review check_c585ace03d55_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c585ace03d55_25 x :=
  witness _ _
example : tests check_c585ace03d55_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第二十八条（节选）　县级以上地方人民政府文物主管部门应当建立本行政区域内的馆藏文物档案。
县级以上职责
-/
def check_c585ace03d55_28 : Rule := ⟨.countyUp, "县级以上地方人民政府文物主管部门", "建立本行政区域内的馆藏文物档案", false⟩
theorem rule_c585ace03d55_28 (xs : List Entry) :
    review check_c585ace03d55_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c585ace03d55_28 x :=
  witness _ _
example : tests check_c585ace03d55_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第三十一条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_cb72b751a051_31 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_cb72b751a051_31 (xs : List Entry) :
    review check_cb72b751a051_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb72b751a051_31 x :=
  witness _ _
example : tests check_cb72b751a051_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第四十五条（节选）　县级以上人民政府有关部门应当加强对商业化运营过程中历史文化资源保护落实情况的监督和指导。
县级以上职责
-/
def check_cb72b751a051_45 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "加强对商业化运营过程中历史文化资源保护落实情况的监督和指导", false⟩
theorem rule_cb72b751a051_45 (xs : List Entry) :
    review check_cb72b751a051_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb72b751a051_45 x :=
  witness _ _
example : tests check_cb72b751a051_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第三十七条（节选）　任何组织或者个人都不得以任何方式干预选民自由行使选举权。
普遍禁止
-/
def check_b609e7393bec_37 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民自由行使选举权", true⟩
theorem rule_b609e7393bec_37 (xs : List Entry) :
    review check_b609e7393bec_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b609e7393bec_37 x :=
  witness _ _
example : tests check_b609e7393bec_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文节选
第十二条（节选）　任何单位或者个人不得销毁或者转移窃电证据。
普遍禁止
-/
def check_43d2f3050348_12 : Rule := ⟨.publicActors, "任何单位或者个人", "销毁或者转移窃电证据", true⟩
theorem rule_43d2f3050348_12 (xs : List Entry) :
    review check_43d2f3050348_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43d2f3050348_12 x :=
  witness _ _
example : tests check_43d2f3050348_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第三十六条（节选）　任何单位和个人不得擅自处理未经县级以上人民政府古树名木主管部门确认死亡的古树名木。
普遍禁止
-/
def check_0a1b5ce57a17_36 : Rule := ⟨.publicActors, "任何单位和个人", "擅自处理未经县级以上人民政府古树名木主管部门确认死亡的古树名木", true⟩
theorem rule_0a1b5ce57a17_36 (xs : List Entry) :
    review check_0a1b5ce57a17_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a1b5ce57a17_36 x :=
  witness _ _
example : tests check_0a1b5ce57a17_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第三十九条（节选）　县级以上人民政府古树名木主管部门应当建立举报制度，公开举报方式，及时受理单位、个人及其他组织对损害古树名木行为的检举，并依法查处。
县级以上职责
-/
def check_0a1b5ce57a17_39 : Rule := ⟨.countyUp, "县级以上人民政府古树名木主管部门", "建立举报制度，公开举报方式，及时受理单位、个人及其他组织对损害古树名木行为的检举，并依法查处", false⟩
theorem rule_0a1b5ce57a17_39 (xs : List Entry) :
    review check_0a1b5ce57a17_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a1b5ce57a17_39 x :=
  witness _ _
example : tests check_0a1b5ce57a17_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第二十二条（节选）　各级人民政府民政、建设、交通行政部门应当对地名、街路标志牌用字的规范化工作进行管理监督。
各级职责
-/
def check_df63dd0f45c9_22 : Rule := ⟨.localLevels, "各级人民政府民政、建设、交通行政部门", "对地名、街路标志牌用字的规范化工作进行管理监督", false⟩
theorem rule_df63dd0f45c9_22 (xs : List Entry) :
    review check_df63dd0f45c9_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_df63dd0f45c9_22 x :=
  witness _ _
example : tests check_df63dd0f45c9_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第五十二条（节选）　县级以上人民政府自然资源、农业农村主管部门应当按照各自职责对本行政区域内贯彻实施土地管理法律、法规的情况进行监督检查。
县级以上职责
-/
def check_818527fe48c0_52 : Rule := ⟨.countyUp, "县级以上人民政府自然资源、农业农村主管部门", "按照各自职责对本行政区域内贯彻实施土地管理法律、法规的情况进行监督检查", false⟩
theorem rule_818527fe48c0_52 (xs : List Entry) :
    review check_818527fe48c0_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_818527fe48c0_52 x :=
  witness _ _
example : tests check_818527fe48c0_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第二十二条（节选）　任何单位和个人不得擅自向社会发布地质灾害预报。
普遍禁止
-/
def check_2d8205710ad5_22 : Rule := ⟨.publicActors, "任何单位和个人", "擅自向社会发布地质灾害预报", true⟩
theorem rule_2d8205710ad5_22 (xs : List Entry) :
    review check_2d8205710ad5_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d8205710ad5_22 x :=
  witness _ _
example : tests check_2d8205710ad5_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第六条（节选）　县级以上人民政府其他有关部门应当按照各自职责，依法做好城乡规划管理的有关工作。
县级以上职责
-/
def check_65f2c8c814b3_6 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，依法做好城乡规划管理的有关工作", false⟩
theorem rule_65f2c8c814b3_6 (xs : List Entry) :
    review check_65f2c8c814b3_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65f2c8c814b3_6 x :=
  witness _ _
example : tests check_65f2c8c814b3_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第五条（节选）　县级以上人民政府有关部门应当按照各自职责，做好城市供热相关的工作。
县级以上职责
-/
def check_1e8b5130c80e_5 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自职责，做好城市供热相关的工作", false⟩
theorem rule_1e8b5130c80e_5 (xs : List Entry) :
    review check_1e8b5130c80e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e8b5130c80e_5 x :=
  witness _ _
example : tests check_1e8b5130c80e_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好与城市公共客运管理有关的工作。
县级以上职责
-/
def check_4f7b9d5e80c3_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好与城市公共客运管理有关的工作", false⟩
theorem rule_4f7b9d5e80c3_4 (xs : List Entry) :
    review check_4f7b9d5e80c3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f7b9d5e80c3_4 x :=
  witness _ _
example : tests check_4f7b9d5e80c3_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第四十一条（节选）　县级以上人民政府应当建立分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，实现生活垃圾分类制度有效覆盖。
县级以上职责
-/
def check_fc175734a1ee_41 : Rule := ⟨.countyUp, "县级以上人民政府", "建立分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，实现生活垃圾分类制度有效覆盖", false⟩
theorem rule_fc175734a1ee_41 (xs : List Entry) :
    review check_fc175734a1ee_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc175734a1ee_41 x :=
  witness _ _
example : tests check_fc175734a1ee_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第五十三条（节选）　任何单位和个人不得占用、损毁或者擅自拆除环境卫生设施。
普遍禁止
-/
def check_fc175734a1ee_53 : Rule := ⟨.publicActors, "任何单位和个人", "占用、损毁或者擅自拆除环境卫生设施", true⟩
theorem rule_fc175734a1ee_53 (xs : List Entry) :
    review check_fc175734a1ee_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc175734a1ee_53 x :=
  witness _ _
example : tests check_fc175734a1ee_53 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第五十五条（节选）　任何单位和个人不得擅自建立垃圾处理场（厂）。
普遍禁止
-/
def check_fc175734a1ee_55 : Rule := ⟨.publicActors, "任何单位和个人", "擅自建立垃圾处理场（厂）", true⟩
theorem rule_fc175734a1ee_55 (xs : List Entry) :
    review check_fc175734a1ee_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc175734a1ee_55 x :=
  witness _ _
example : tests check_fc175734a1ee_55 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第五条（节选）　县级以上人民政府应当将城镇饮用水水源保护工作作为对下级政府及其负责人考核评价的内容。
县级以上职责
-/
def check_38d11e89674b_5 : Rule := ⟨.countyUp, "县级以上人民政府", "将城镇饮用水水源保护工作作为对下级政府及其负责人考核评价的内容", false⟩
theorem rule_38d11e89674b_5 (xs : List Entry) :
    review check_38d11e89674b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_38d11e89674b_5 x :=
  witness _ _
example : tests check_38d11e89674b_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第七条（节选）　县级以上人民政府及其有关主管部门应当鼓励应用先进科学技术保护城镇饮用水水源。
县级以上职责
-/
def check_38d11e89674b_7 : Rule := ⟨.countyUp, "县级以上人民政府及其有关主管部门", "鼓励应用先进科学技术保护城镇饮用水水源", false⟩
theorem rule_38d11e89674b_7 (xs : List Entry) :
    review check_38d11e89674b_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_38d11e89674b_7 x :=
  witness _ _
example : tests check_38d11e89674b_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第八条（节选）　县级以上人民政府应当组织编制本行政区域城镇饮用水水源保护规划。
县级以上职责
-/
def check_38d11e89674b_8 : Rule := ⟨.countyUp, "县级以上人民政府", "组织编制本行政区域城镇饮用水水源保护规划", false⟩
theorem rule_38d11e89674b_8 (xs : List Entry) :
    review check_38d11e89674b_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_38d11e89674b_8 x :=
  witness _ _
example : tests check_38d11e89674b_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第十四条（节选）　任何单位和个人不得生产、进口或者销售大气污染物排放超过标准的机动车船、非道路移动机械。
普遍禁止
-/
def check_0ca52f429a69_14 : Rule := ⟨.publicActors, "任何单位和个人", "生产、进口或者销售大气污染物排放超过标准的机动车船、非道路移动机械", true⟩
theorem rule_0ca52f429a69_14 (xs : List Entry) :
    review check_0ca52f429a69_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ca52f429a69_14 x :=
  witness _ _
example : tests check_0ca52f429a69_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第四十九条（节选）　县级以上人民政府教育督导机构应当将学前教育纳入督导及年度工作目标考核范围。
县级以上职责
-/
def check_fa9cb7ce2361_49 : Rule := ⟨.countyUp, "县级以上人民政府教育督导机构", "将学前教育纳入督导及年度工作目标考核范围", false⟩
theorem rule_fa9cb7ce2361_49 (xs : List Entry) :
    review check_fa9cb7ce2361_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa9cb7ce2361_49 x :=
  witness _ _
example : tests check_fa9cb7ce2361_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第五条（节选）　任何组织或者个人不得利用宗教进行危害国家安全、破坏社会秩序、损害公民身体健康、妨碍国家教育制度，干预行政、司法、教育等国家职能的实施，以及其他损害国家利益、社会公共利益和公民合法权益等违法活动。
普遍禁止
-/
def check_60fdad97aa85_5 : Rule := ⟨.publicActors, "任何组织或者个人", "利用宗教进行危害国家安全、破坏社会秩序、损害公民身体健康、妨碍国家教育制度，干预行政、司法、教育等国家职能的实施，以及其他损害国家利益、社会公共利益和公民合法权益等违法活动", true⟩
theorem rule_60fdad97aa85_5 (xs : List Entry) :
    review check_60fdad97aa85_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60fdad97aa85_5 x :=
  witness _ _
example : tests check_60fdad97aa85_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第十六条（节选）　各级人民政府应当依法妥善处理宗教团体、宗教活动场所的土地使用、房产等历史遗留问题。
各级职责
-/
def check_60fdad97aa85_16 : Rule := ⟨.localLevels, "各级人民政府", "依法妥善处理宗教团体、宗教活动场所的土地使用、房产等历史遗留问题", false⟩
theorem rule_60fdad97aa85_16 (xs : List Entry) :
    review check_60fdad97aa85_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60fdad97aa85_16 x :=
  witness _ _
example : tests check_60fdad97aa85_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第三十条（节选）　县级以上人民政府人民防空主管部门应当按照国家有关规定把人民防空预算外资金纳入人民防空经费预算统一管理。
县级以上职责
-/
def check_1ad0fbf75278_30 : Rule := ⟨.countyUp, "县级以上人民政府人民防空主管部门", "按照国家有关规定把人民防空预算外资金纳入人民防空经费预算统一管理", false⟩
theorem rule_1ad0fbf75278_30 (xs : List Entry) :
    review check_1ad0fbf75278_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1ad0fbf75278_30 x :=
  witness _ _
example : tests check_1ad0fbf75278_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第四十一条（节选）　各级人民政府财政部门必须按时足额拨付。
各级职责
-/
def check_1ff4c66268bc_41 : Rule := ⟨.localLevels, "各级人民政府财政部门", "按时足额拨付", false⟩
theorem rule_1ff4c66268bc_41 (xs : List Entry) :
    review check_1ff4c66268bc_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1ff4c66268bc_41 x :=
  witness _ _
example : tests check_1ff4c66268bc_41 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第十八条（节选）　县级以上地方各级人民政府应当在每年六月至九月期间，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准。
县级以上职责
-/
def check_8c311be551e7_18 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "在每年六月至九月期间，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准", false⟩
theorem rule_8c311be551e7_18 (xs : List Entry) :
    review check_8c311be551e7_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8c311be551e7_18 x :=
  witness _ _
example : tests check_8c311be551e7_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第二十一条（节选）　县级以上地方各级人民政府应当在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况。
县级以上职责
-/
def check_8c311be551e7_21 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况", false⟩
theorem rule_8c311be551e7_21 (xs : List Entry) :
    review check_8c311be551e7_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8c311be551e7_21 x :=
  witness _ _
example : tests check_8c311be551e7_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第二十五条（节选）　各级人民政府应当视财力状况逐步增加对居民委员会的拨款数额。
各级职责
-/
def check_7c539404dc9a_25 : Rule := ⟨.localLevels, "各级人民政府", "视财力状况逐步增加对居民委员会的拨款数额", false⟩
theorem rule_7c539404dc9a_25 (xs : List Entry) :
    review check_7c539404dc9a_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c539404dc9a_25 x :=
  witness _ _
example : tests check_7c539404dc9a_25 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第十条（节选）　任何组织和个人不得擅自将依法成立的工会组织及其工作机构撤销、合并或者归属其他工作部门。
普遍禁止
-/
def check_bef7a32f49c4_10 : Rule := ⟨.publicActors, "任何组织和个人", "擅自将依法成立的工会组织及其工作机构撤销、合并或者归属其他工作部门", true⟩
theorem rule_bef7a32f49c4_10 (xs : List Entry) :
    review check_bef7a32f49c4_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bef7a32f49c4_10 x :=
  witness _ _
example : tests check_bef7a32f49c4_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第二十一条（节选）　县级以上人民政府人力资源和社会保障行政部门应当会同同级工会和企业方面代表，建立劳动关系三方协商机制，共同研究解决劳动关系方面的重大问题。
县级以上职责
-/
def check_bef7a32f49c4_21 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障行政部门", "会同同级工会和企业方面代表，建立劳动关系三方协商机制，共同研究解决劳动关系方面的重大问题", false⟩
theorem rule_bef7a32f49c4_21 (xs : List Entry) :
    review check_bef7a32f49c4_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bef7a32f49c4_21 x :=
  witness _ _
example : tests check_bef7a32f49c4_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第十七条（节选）　任何单位和个人不得以任何借口侵犯归侨、侨眷的侨汇。
普遍禁止
-/
def check_76896c41a232_17 : Rule := ⟨.publicActors, "任何单位和个人", "以任何借口侵犯归侨、侨眷的侨汇", true⟩
theorem rule_76896c41a232_17 (xs : List Entry) :
    review check_76896c41a232_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76896c41a232_17 x :=
  witness _ _
example : tests check_76896c41a232_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第十九条（节选）　任何组织或者个人不得非法开拆、毁弃、隐匿、盗窃归侨、侨眷的信件和邮件。
普遍禁止
-/
def check_76896c41a232_19 : Rule := ⟨.publicActors, "任何组织或者个人", "非法开拆、毁弃、隐匿、盗窃归侨、侨眷的信件和邮件", true⟩
theorem rule_76896c41a232_19 (xs : List Entry) :
    review check_76896c41a232_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76896c41a232_19 x :=
  witness _ _
example : tests check_76896c41a232_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第五条（节选）　县级以上人民政府有关部门应当在各自的职责范围内做好保护广播电视设施的宣传教育、维护广播电视设施周围的社会治安秩序等工作。
县级以上职责
-/
def check_68763c07e918_5 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "在各自的职责范围内做好保护广播电视设施的宣传教育、维护广播电视设施周围的社会治安秩序等工作", false⟩
theorem rule_68763c07e918_5 (xs : List Entry) :
    review check_68763c07e918_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_68763c07e918_5 x :=
  witness _ _
example : tests check_68763c07e918_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第六条（节选）　县级以上人民政府民政部门应当会同有关部门制定慈善文化公益宣传工作计划，组织、指导和协调有关部门及单位开展慈善文化宣传活动。
县级以上职责
-/
def check_5fa4f7e55716_6 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "会同有关部门制定慈善文化公益宣传工作计划，组织、指导和协调有关部门及单位开展慈善文化宣传活动", false⟩
theorem rule_5fa4f7e55716_6 (xs : List Entry) :
    review check_5fa4f7e55716_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5fa4f7e55716_6 x :=
  witness _ _
example : tests check_5fa4f7e55716_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第二十五条（节选）　任何组织和个人不得私分、挪用、截留或者侵占慈善财产。
普遍禁止
-/
def check_5fa4f7e55716_25 : Rule := ⟨.publicActors, "任何组织和个人", "私分、挪用、截留或者侵占慈善财产", true⟩
theorem rule_5fa4f7e55716_25 (xs : List Entry) :
    review check_5fa4f7e55716_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5fa4f7e55716_25 x :=
  witness _ _
example : tests check_5fa4f7e55716_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第四十二条（节选）　县级以上人民政府民政部门应当采取措施为初创期慈善组织在办公场地、资金、能力建设等方面提供支持，提升慈善组织发展能力。
县级以上职责
-/
def check_5fa4f7e55716_42 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "采取措施为初创期慈善组织在办公场地、资金、能力建设等方面提供支持，提升慈善组织发展能力", false⟩
theorem rule_5fa4f7e55716_42 (xs : List Entry) :
    review check_5fa4f7e55716_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5fa4f7e55716_42 x :=
  witness _ _
example : tests check_5fa4f7e55716_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第四十五条（节选）　县级以上人民政府应当加大对扶贫济困类慈善活动的支持，按照国家有关规定实行特殊的优惠政策。
县级以上职责
-/
def check_5fa4f7e55716_45 : Rule := ⟨.countyUp, "县级以上人民政府", "加大对扶贫济困类慈善活动的支持，按照国家有关规定实行特殊的优惠政策", false⟩
theorem rule_5fa4f7e55716_45 (xs : List Entry) :
    review check_5fa4f7e55716_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5fa4f7e55716_45 x :=
  witness _ _
example : tests check_5fa4f7e55716_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第六条（节选）　县级以上人民政府科技、农业等部门应当通过新型农业农村创新创业服务平台等载体，促进先进实用技术向农村转移。
县级以上职责
-/
def check_aa89eb196cb2_6 : Rule := ⟨.countyUp, "县级以上人民政府科技、农业等部门", "通过新型农业农村创新创业服务平台等载体，促进先进实用技术向农村转移", false⟩
theorem rule_aa89eb196cb2_6 (xs : List Entry) :
    review check_aa89eb196cb2_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa89eb196cb2_6 x :=
  witness _ _
example : tests check_aa89eb196cb2_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第二十三条（节选）　县级以上人民政府科学技术行政部门、人力资源和社会保障等部门应当加强对专业化技术转移人才的培养、培训工作。
县级以上职责
-/
def check_aa89eb196cb2_23 : Rule := ⟨.countyUp, "县级以上人民政府科学技术行政部门、人力资源和社会保障等部门", "加强对专业化技术转移人才的培养、培训工作", false⟩
theorem rule_aa89eb196cb2_23 (xs : List Entry) :
    review check_aa89eb196cb2_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa89eb196cb2_23 x :=
  witness _ _
example : tests check_aa89eb196cb2_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第十六条（节选）　任何单位和个人不得限制、阻碍本行政区域外的旅行社、导游和旅游车辆在本地的合法旅游经营活动。
普遍禁止
-/
def check_919056f00d1e_16 : Rule := ⟨.publicActors, "任何单位和个人", "限制、阻碍本行政区域外的旅行社、导游和旅游车辆在本地的合法旅游经营活动", true⟩
theorem rule_919056f00d1e_16 (xs : List Entry) :
    review check_919056f00d1e_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_919056f00d1e_16 x :=
  witness _ _
example : tests check_919056f00d1e_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第二十二条（节选）　县级以上人民政府旅游主管部门以及有关部门应当在春节、国庆节等法定假日放假前一周以及节假日期间，通过大众传媒逐日向社会发布主要景区的气象、住宿、交通以及游客承载量等信息。
县级以上职责
-/
def check_919056f00d1e_22 : Rule := ⟨.countyUp, "县级以上人民政府旅游主管部门以及有关部门", "在春节、国庆节等法定假日放假前一周以及节假日期间，通过大众传媒逐日向社会发布主要景区的气象、住宿、交通以及游客承载量等信息", false⟩
theorem rule_919056f00d1e_22 (xs : List Entry) :
    review check_919056f00d1e_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_919056f00d1e_22 x :=
  witness _ _
example : tests check_919056f00d1e_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第二十八条（节选）　县级以上人民政府旅游主管部门和有关部门应当加强对旅游经营者和从业人员职业道德教育的指导，组织开展旅游服务规范、标准、技能的培训，提高旅游服务质量。
县级以上职责
-/
def check_919056f00d1e_28 : Rule := ⟨.countyUp, "县级以上人民政府旅游主管部门和有关部门", "加强对旅游经营者和从业人员职业道德教育的指导，组织开展旅游服务规范、标准、技能的培训，提高旅游服务质量", false⟩
theorem rule_919056f00d1e_28 (xs : List Entry) :
    review check_919056f00d1e_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_919056f00d1e_28 x :=
  witness _ _
example : tests check_919056f00d1e_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第二十四条（节选）　任何单位或者个人不得擅自编制和使用无线电台（站）识别码。
普遍禁止
-/
def check_f7d5f7ad694b_24 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自编制和使用无线电台（站）识别码", true⟩
theorem rule_f7d5f7ad694b_24 (xs : List Entry) :
    review check_f7d5f7ad694b_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7d5f7ad694b_24 x :=
  witness _ _
example : tests check_f7d5f7ad694b_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第二十八条（节选）　任何单位或者个人不得生产、进口、销售和使用未经国家无线电管理机构型号核准或者未标明其型号核准代码的无线电发射设备。
普遍禁止
-/
def check_f7d5f7ad694b_28 : Rule := ⟨.publicActors, "任何单位或者个人", "生产、进口、销售和使用未经国家无线电管理机构型号核准或者未标明其型号核准代码的无线电发射设备", true⟩
theorem rule_f7d5f7ad694b_28 (xs : List Entry) :
    review check_f7d5f7ad694b_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7d5f7ad694b_28 x :=
  witness _ _
example : tests check_f7d5f7ad694b_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第二十九条（节选）　任何单位或者个人不得擅自改变无线电发射设备的性能和主要技术参数。
普遍禁止
-/
def check_f7d5f7ad694b_29 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自改变无线电发射设备的性能和主要技术参数", true⟩
theorem rule_f7d5f7ad694b_29 (xs : List Entry) :
    review check_f7d5f7ad694b_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7d5f7ad694b_29 x :=
  witness _ _
example : tests check_f7d5f7ad694b_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第三十一条（节选）　任何单位和个人不得藏匿、转移、盗掘已被依法隔离、封存、处理的动物和动物产品。
普遍禁止
-/
def check_788e56ce49a4_31 : Rule := ⟨.publicActors, "任何单位和个人", "藏匿、转移、盗掘已被依法隔离、封存、处理的动物和动物产品", true⟩
theorem rule_788e56ce49a4_31 (xs : List Entry) :
    review check_788e56ce49a4_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_788e56ce49a4_31 x :=
  witness _ _
example : tests check_788e56ce49a4_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第四十三条（节选）　任何单位和个人不得买卖、加工、随意弃置病死动物和病害动物产品。
普遍禁止
-/
def check_788e56ce49a4_43 : Rule := ⟨.publicActors, "任何单位和个人", "买卖、加工、随意弃置病死动物和病害动物产品", true⟩
theorem rule_788e56ce49a4_43 (xs : List Entry) :
    review check_788e56ce49a4_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_788e56ce49a4_43 x :=
  witness _ _
example : tests check_788e56ce49a4_43 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第八条（节选）　居民委员会、村民委员会应当设置专人专岗负责未成年人保护工作，协助乡镇人民政府、街道办事处以及有关部门和社会力量，开展未成年人保护工作，宣传未成年人保护的法律法规，给予困境未成年人、留守未成年人、流动未成年人关爱帮扶并建立信息档案。
村居委员会职责
-/
def check_b606c4ec4455_8 : Rule := ⟨.committees, "居民委员会、村民委员会", "设置专人专岗负责未成年人保护工作，协助乡镇人民政府、街道办事处以及有关部门和社会力量，开展未成年人保护工作，宣传未成年人保护的法律法规，给予困境未成年人、留守未成年人、流动未成年人关爱帮扶并建立信息档案", false⟩
theorem rule_b606c4ec4455_8 (xs : List Entry) :
    review check_b606c4ec4455_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b606c4ec4455_8 x :=
  witness _ _
example : tests check_b606c4ec4455_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d898fb1da0fed
原文节选
第十条（节选）　各级人民政府应当加强心理健康服务体系和人才队伍建设，依托大数据、人工智能等新技术，完善未成年人心理问题预警、早期发现和及时干预机制，培育、引导和规范有关社会组织、社会工作者开展家庭教育指导服务，为未成年人的心理辅导、康复救助、监护及收养评估等提供专业服务。
各级职责
-/
def check_b606c4ec4455_10 : Rule := ⟨.localLevels, "各级人民政府", "加强心理健康服务体系和人才队伍建设，依托大数据、人工智能等新技术，完善未成年人心理问题预警、早期发现和及时干预机制，培育、引导和规范有关社会组织、社会工作者开展家庭教育指导服务，为未成年人的心理辅导、康复救助、监护及收养评估等提供专业服务", false⟩
theorem rule_b606c4ec4455_10 (xs : List Entry) :
    review check_b606c4ec4455_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b606c4ec4455_10 x :=
  witness _ _
example : tests check_b606c4ec4455_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第五条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_7844bf58a150_5 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_7844bf58a150_5 (xs : List Entry) :
    review check_7844bf58a150_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7844bf58a150_5 x :=
  witness _ _
example : tests check_7844bf58a150_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第二十二条（节选）　任何单位和个人不得阻挠或者拖延规划的实施。
普遍禁止
-/
def check_19385eb33238_22 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠或者拖延规划的实施", true⟩
theorem rule_19385eb33238_22 (xs : List Entry) :
    review check_19385eb33238_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19385eb33238_22 x :=
  witness _ _
example : tests check_19385eb33238_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第三十五条（节选）　任何单位和个人都应当遵守国家和省有关村镇房屋、公共设施的管理规定，保证房屋的使用安全和公共设施的正常使用。
普遍义务
-/
def check_19385eb33238_35 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守国家和省有关村镇房屋、公共设施的管理规定，保证房屋的使用安全和公共设施的正常使用", false⟩
theorem rule_19385eb33238_35 (xs : List Entry) :
    review check_19385eb33238_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19385eb33238_35 x :=
  witness _ _
example : tests check_19385eb33238_35 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文节选
第三十七条（节选）　任何单位和个人都应当维护村容镇貌和环境卫生，妥善处理粪堆、垃圾堆、柴草堆，养护树木花草，美化环境。
普遍义务
-/
def check_19385eb33238_37 : Rule := ⟨.publicActors, "任何单位和个人都", "维护村容镇貌和环境卫生，妥善处理粪堆、垃圾堆、柴草堆，养护树木花草，美化环境", false⟩
theorem rule_19385eb33238_37 (xs : List Entry) :
    review check_19385eb33238_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19385eb33238_37 x :=
  witness _ _
example : tests check_19385eb33238_37 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第四十四条（节选）　县级以上人民政府林业主管部门应当加强林业有害生物灾（疫）情应急物资储备库建设，本着规模适度、配置科学、突出重点、保障急需的原则储备应急物资。
县级以上职责
-/
def check_49e360636412_44 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门", "加强林业有害生物灾（疫）情应急物资储备库建设，本着规模适度、配置科学、突出重点、保障急需的原则储备应急物资", false⟩
theorem rule_49e360636412_44 (xs : List Entry) :
    review check_49e360636412_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_49e360636412_44 x :=
  witness _ _
example : tests check_49e360636412_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第六条（节选）　县级以上人民政府应当建立林地保护发展的管理机制和发展目标责任制，加强林地保护体系建设。
县级以上职责
-/
def check_ab302f4a14e9_6 : Rule := ⟨.countyUp, "县级以上人民政府", "建立林地保护发展的管理机制和发展目标责任制，加强林地保护体系建设", false⟩
theorem rule_ab302f4a14e9_6 (xs : List Entry) :
    review check_ab302f4a14e9_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab302f4a14e9_6 x :=
  witness _ _
example : tests check_ab302f4a14e9_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第十五条（节选）　县级以上人民政府应当依据国家有关规定对林地进行系统评价定级，划定保护等级，分别制定相应的保护管理措施。
县级以上职责
-/
def check_ab302f4a14e9_15 : Rule := ⟨.countyUp, "县级以上人民政府", "依据国家有关规定对林地进行系统评价定级，划定保护等级，分别制定相应的保护管理措施", false⟩
theorem rule_ab302f4a14e9_15 (xs : List Entry) :
    review check_ab302f4a14e9_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab302f4a14e9_15 x :=
  witness _ _
example : tests check_ab302f4a14e9_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第三十条（节选）　县级以上人民政府及其有关部门应当加强政策制定、政府采购、社会治理等方面的推荐性标准引用，促进推荐性标准实施。
县级以上职责
-/
def check_ba6f621dd53e_30 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "加强政策制定、政府采购、社会治理等方面的推荐性标准引用，促进推荐性标准实施", false⟩
theorem rule_ba6f621dd53e_30 (xs : List Entry) :
    review check_ba6f621dd53e_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba6f621dd53e_30 x :=
  witness _ _
example : tests check_ba6f621dd53e_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第四十六条（节选）　县级以上人民政府标准化主管部门和有关部门应当建立标准分类监督机制。
县级以上职责
-/
def check_ba6f621dd53e_46 : Rule := ⟨.countyUp, "县级以上人民政府标准化主管部门和有关部门", "建立标准分类监督机制", false⟩
theorem rule_ba6f621dd53e_46 (xs : List Entry) :
    review check_ba6f621dd53e_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba6f621dd53e_46 x :=
  witness _ _
example : tests check_ba6f621dd53e_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第四十九条（节选）　县级以上人民政府标准化主管部门和有关部门应当向社会公开受理举报、投诉的电话、信箱或者电子邮件地址，并安排人员受理举报、投诉。
县级以上职责
-/
def check_ba6f621dd53e_49 : Rule := ⟨.countyUp, "县级以上人民政府标准化主管部门和有关部门", "向社会公开受理举报、投诉的电话、信箱或者电子邮件地址，并安排人员受理举报、投诉", false⟩
theorem rule_ba6f621dd53e_49 (xs : List Entry) :
    review check_ba6f621dd53e_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba6f621dd53e_49 x :=
  witness _ _
example : tests check_ba6f621dd53e_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第四十二条（节选）　各级人民政府公安、交通部门应当保障执行森林火灾扑救任务的车辆优先通行。
各级职责
-/
def check_016e878c4211_42 : Rule := ⟨.localLevels, "各级人民政府公安、交通部门", "保障执行森林火灾扑救任务的车辆优先通行", false⟩
theorem rule_016e878c4211_42 (xs : List Entry) :
    review check_016e878c4211_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_016e878c4211_42 x :=
  witness _ _
example : tests check_016e878c4211_42 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第二十条（节选）　各级人民政府应当加强对反映中华民族共同体形成和发展的文物古迹、传统建筑、名城名镇名村、历史街区、传统村落以及非物质文化遗产等各类文化资源的发掘、保护和合理利用。
各级职责
-/
def check_a981f432ac65_20 : Rule := ⟨.localLevels, "各级人民政府", "加强对反映中华民族共同体形成和发展的文物古迹、传统建筑、名城名镇名村、历史街区、传统村落以及非物质文化遗产等各类文化资源的发掘、保护和合理利用", false⟩
theorem rule_a981f432ac65_20 (xs : List Entry) :
    review check_a981f432ac65_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a981f432ac65_20 x :=
  witness _ _
example : tests check_a981f432ac65_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第三十五条（节选）　各级人民政府应当支持图书馆、博物馆、文化馆（站）、纪念馆、美术馆、科技馆、工人文化宫、青少年宫等公共文化服务单位，开展反映中华民族历史和国家繁荣发展等方面内容的展示和交流活动。
各级职责
-/
def check_a981f432ac65_35 : Rule := ⟨.localLevels, "各级人民政府", "支持图书馆、博物馆、文化馆（站）、纪念馆、美术馆、科技馆、工人文化宫、青少年宫等公共文化服务单位，开展反映中华民族历史和国家繁荣发展等方面内容的展示和交流活动", false⟩
theorem rule_a981f432ac65_35 (xs : List Entry) :
    review check_a981f432ac65_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a981f432ac65_35 x :=
  witness _ _
example : tests check_a981f432ac65_35 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第三十六条（节选）　县级以上人民政府民族工作部门应当会同文化和旅游、文物等部门，依托中华民族共同体理论和史料，规范展陈展示、宣传讲解等内容。
县级以上职责
-/
def check_a981f432ac65_36 : Rule := ⟨.countyUp, "县级以上人民政府民族工作部门", "会同文化和旅游、文物等部门，依托中华民族共同体理论和史料，规范展陈展示、宣传讲解等内容", false⟩
theorem rule_a981f432ac65_36 (xs : List Entry) :
    review check_a981f432ac65_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a981f432ac65_36 x :=
  witness _ _
example : tests check_a981f432ac65_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第三十七条（节选）　任何组织和个人不得以文字、图片和音视频等方式，制作和传播含有民族仇恨、民族歧视等破坏民族团结进步内容的信息。
普遍禁止
-/
def check_a981f432ac65_37 : Rule := ⟨.publicActors, "任何组织和个人", "以文字、图片和音视频等方式，制作和传播含有民族仇恨、民族歧视等破坏民族团结进步内容的信息", true⟩
theorem rule_a981f432ac65_37 (xs : List Entry) :
    review check_a981f432ac65_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a981f432ac65_37 x :=
  witness _ _
example : tests check_a981f432ac65_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第三条（节选）　县级以上人民政府其他有关部门应当在各自职责范围内，依法做好同民用建筑节能与发展新型墙体材料有关的工作。
县级以上职责
-/
def check_c31abd5f85ef_3 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "在各自职责范围内，依法做好同民用建筑节能与发展新型墙体材料有关的工作", false⟩
theorem rule_c31abd5f85ef_3 (xs : List Entry) :
    review check_c31abd5f85ef_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c31abd5f85ef_3 x :=
  witness _ _
example : tests check_c31abd5f85ef_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第十二条（节选）　县级以上人民政府应当安排民用建筑节能资金，用于支持民用建筑节能的科学技术研究和标准制定、既有建筑围护结构和供热系统的节能改造、可再生能源的应用以及民用建筑节能示范工程、节能项目的推广。
县级以上职责
-/
def check_c31abd5f85ef_12 : Rule := ⟨.countyUp, "县级以上人民政府", "安排民用建筑节能资金，用于支持民用建筑节能的科学技术研究和标准制定、既有建筑围护结构和供热系统的节能改造、可再生能源的应用以及民用建筑节能示范工程、节能项目的推广", false⟩
theorem rule_c31abd5f85ef_12 (xs : List Entry) :
    review check_c31abd5f85ef_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c31abd5f85ef_12 x :=
  witness _ _
example : tests check_c31abd5f85ef_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第十五条（节选）　县级以上人民政府及其有关部门应当结合本省发展规划和产业政策等，健全项目推介、信息发布机制，及时发布鼓励民营经济投资的重大项目信息，引导民营经济投资重点领域。
县级以上职责
-/
def check_18a634f3a76b_15 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "结合本省发展规划和产业政策等，健全项目推介、信息发布机制，及时发布鼓励民营经济投资的重大项目信息，引导民营经济投资重点领域", false⟩
theorem rule_18a634f3a76b_15 (xs : List Entry) :
    review check_18a634f3a76b_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18a634f3a76b_15 x :=
  witness _ _
example : tests check_18a634f3a76b_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第二十二条（节选）　各级人民政府及其有关部门应当为动产和权利质押登记、估值、交易流通、信息共享等提供支持和便利。
各级职责
-/
def check_18a634f3a76b_22 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "为动产和权利质押登记、估值、交易流通、信息共享等提供支持和便利", false⟩
theorem rule_18a634f3a76b_22 (xs : List Entry) :
    review check_18a634f3a76b_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18a634f3a76b_22 x :=
  witness _ _
example : tests check_18a634f3a76b_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第四十五条（节选）　各级人民政府及其有关部门应当定期评估本地区、本行业领域涉及民营经济发展的政府规章、规范性文件执行情况以及实施效果，及时做好调整或者清理工作。
各级职责
-/
def check_18a634f3a76b_45 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "定期评估本地区、本行业领域涉及民营经济发展的政府规章、规范性文件执行情况以及实施效果，及时做好调整或者清理工作", false⟩
theorem rule_18a634f3a76b_45 (xs : List Entry) :
    review check_18a634f3a76b_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18a634f3a76b_45 x :=
  witness _ _
example : tests check_18a634f3a76b_45 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第六十五条（节选）　任何单位和个人不得利用互联网等传播渠道，以侮辱、诽谤等方式恶意侵害民营经济组织及其经营者的人格权益。
普遍禁止
-/
def check_18a634f3a76b_65 : Rule := ⟨.publicActors, "任何单位和个人", "利用互联网等传播渠道，以侮辱、诽谤等方式恶意侵害民营经济组织及其经营者的人格权益", true⟩
theorem rule_18a634f3a76b_65 (xs : List Entry) :
    review check_18a634f3a76b_65 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18a634f3a76b_65 x :=
  witness _ _
example : tests check_18a634f3a76b_65 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第十三条（节选）　各级人民政府、有关部门应当采取自建、租用、政府购买服务等多种方式，加强农村、社区气象信息传播设施建设，将气象防灾减灾纳入基层网格化管理，提升基层气象信息服务能力。
各级职责
-/
def check_948b9a0cbd3d_13 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "采取自建、租用、政府购买服务等多种方式，加强农村、社区气象信息传播设施建设，将气象防灾减灾纳入基层网格化管理，提升基层气象信息服务能力", false⟩
theorem rule_948b9a0cbd3d_13 (xs : List Entry) :
    review check_948b9a0cbd3d_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_948b9a0cbd3d_13 x :=
  witness _ _
example : tests check_948b9a0cbd3d_13 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第二十条（节选）　县级以上人民政府、有关部门应当加强农业领域气象信息服务能力建设，推进气象信息在粮食生产、农业保险、黑土地保护、特色农业等领域中的应用，科学利用气象信息指导农业生产、调整农业结构，组织开展精细化农业气象服务、农业气象灾害防御等工作。
县级以上职责
-/
def check_948b9a0cbd3d_20 : Rule := ⟨.countyUp, "县级以上人民政府、有关部门", "加强农业领域气象信息服务能力建设，推进气象信息在粮食生产、农业保险、黑土地保护、特色农业等领域中的应用，科学利用气象信息指导农业生产、调整农业结构，组织开展精细化农业气象服务、农业气象灾害防御等工作", false⟩
theorem rule_948b9a0cbd3d_20 (xs : List Entry) :
    review check_948b9a0cbd3d_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_948b9a0cbd3d_20 x :=
  witness _ _
example : tests check_948b9a0cbd3d_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第二十二条（节选）　县级以上人民政府、有关部门应当支持气象信息在气候资源保护和开发利用中的应用，建立健全气候生态产品价值实现机制，组织开展气候宜居地、天然氧吧、避暑旅游目的地等气候生态品牌创建工作。
县级以上职责
-/
def check_948b9a0cbd3d_22 : Rule := ⟨.countyUp, "县级以上人民政府、有关部门", "支持气象信息在气候资源保护和开发利用中的应用，建立健全气候生态产品价值实现机制，组织开展气候宜居地、天然氧吧、避暑旅游目的地等气候生态品牌创建工作", false⟩
theorem rule_948b9a0cbd3d_22 (xs : List Entry) :
    review check_948b9a0cbd3d_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_948b9a0cbd3d_22 x :=
  witness _ _
example : tests check_948b9a0cbd3d_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第六条（节选）　县级以上人民政府有关部门应当按照职责分工，做好本行政区域内的气象灾害防御工作。
县级以上职责
-/
def check_fa80754e2ce7_6 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照职责分工，做好本行政区域内的气象灾害防御工作", false⟩
theorem rule_fa80754e2ce7_6 (xs : List Entry) :
    review check_fa80754e2ce7_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa80754e2ce7_6 x :=
  witness _ _
example : tests check_fa80754e2ce7_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第十条（节选）　各级人民政府、有关部门应当组织开展气象灾害防御法律、法规和应急救灾知识的宣传普及，促进气象防灾减灾科普展馆、科普基地建设，提高公众的防灾减灾意识和能力。
各级职责
-/
def check_fa80754e2ce7_10 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "组织开展气象灾害防御法律、法规和应急救灾知识的宣传普及，促进气象防灾减灾科普展馆、科普基地建设，提高公众的防灾减灾意识和能力", false⟩
theorem rule_fa80754e2ce7_10 (xs : List Entry) :
    review check_fa80754e2ce7_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa80754e2ce7_10 x :=
  witness _ _
example : tests check_fa80754e2ce7_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第十一条（节选）　县级以上人民政府、有关部门应当鼓励和支持气象灾害防御科学技术的研究和推广应用，推动人工智能、大数据等数智化建设与气象深度融合，加强气象灾害防御科学技术交流与合作。
县级以上职责
-/
def check_fa80754e2ce7_11 : Rule := ⟨.countyUp, "县级以上人民政府、有关部门", "鼓励和支持气象灾害防御科学技术的研究和推广应用，推动人工智能、大数据等数智化建设与气象深度融合，加强气象灾害防御科学技术交流与合作", false⟩
theorem rule_fa80754e2ce7_11 (xs : List Entry) :
    review check_fa80754e2ce7_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa80754e2ce7_11 x :=
  witness _ _
example : tests check_fa80754e2ce7_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第四十条（节选）　县级以上人民政府、有关部门应当加强交通气象灾害监测预报预警能力建设，开展分灾种、分路段、分水域的精细化交通气象灾害预报预警，强化恶劣天气道路安全气象保障。
县级以上职责
-/
def check_fa80754e2ce7_40 : Rule := ⟨.countyUp, "县级以上人民政府、有关部门", "加强交通气象灾害监测预报预警能力建设，开展分灾种、分路段、分水域的精细化交通气象灾害预报预警，强化恶劣天气道路安全气象保障", false⟩
theorem rule_fa80754e2ce7_40 (xs : List Entry) :
    review check_fa80754e2ce7_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa80754e2ce7_40 x :=
  witness _ _
example : tests check_fa80754e2ce7_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第十一条（节选）　县级以上人民政府应当按照气象设施建设规划的要求，合理安排气象设施建设用地，保障气象设施建设顺利进行。
县级以上职责
-/
def check_0821c50c221d_11 : Rule := ⟨.countyUp, "县级以上人民政府", "按照气象设施建设规划的要求，合理安排气象设施建设用地，保障气象设施建设顺利进行", false⟩
theorem rule_0821c50c221d_11 (xs : List Entry) :
    review check_0821c50c221d_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0821c50c221d_11 x :=
  witness _ _
example : tests check_0821c50c221d_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第二十一条（节选）　任何单位和个人不得随意占用、损坏水土保持设施。
普遍禁止
-/
def check_090c60e210c8_21 : Rule := ⟨.publicActors, "任何单位和个人", "随意占用、损坏水土保持设施", true⟩
theorem rule_090c60e210c8_21 (xs : List Entry) :
    review check_090c60e210c8_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_090c60e210c8_21 x :=
  witness _ _
example : tests check_090c60e210c8_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第十六条（节选）　任何单位和个人不得挤占、干扰或者破坏水文机构使用的无线频道、信道和专用有线通信线路与设施。
普遍禁止
-/
def check_fdf66984b7a3_16 : Rule := ⟨.publicActors, "任何单位和个人", "挤占、干扰或者破坏水文机构使用的无线频道、信道和专用有线通信线路与设施", true⟩
theorem rule_fdf66984b7a3_16 (xs : List Entry) :
    review check_fdf66984b7a3_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fdf66984b7a3_16 x :=
  witness _ _
example : tests check_fdf66984b7a3_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省水文条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69bbdd4b37fd
原文节选
第二十条（节选）　县级以上人民政府水利、自然资源、生态环境、交通运输、农业农村、气象等部门应当互相通报水文监测数据，实行信息共享。
县级以上职责
-/
def check_fdf66984b7a3_20 : Rule := ⟨.countyUp, "县级以上人民政府水利、自然资源、生态环境、交通运输、农业农村、气象等部门", "互相通报水文监测数据，实行信息共享", false⟩
theorem rule_fdf66984b7a3_20 (xs : List Entry) :
    review check_fdf66984b7a3_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fdf66984b7a3_20 x :=
  witness _ _
example : tests check_fdf66984b7a3_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第四条（节选）　县级以上人民政府应当加强对本级水网建设工作的组织领导，将本级水网建设纳入国民经济和社会发展规划，建立健全统筹协调机制，协调解决本级水网建设中的资金投入、用地保障、生态保护等问题。
县级以上职责
-/
def check_c24229e3dc52_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对本级水网建设工作的组织领导，将本级水网建设纳入国民经济和社会发展规划，建立健全统筹协调机制，协调解决本级水网建设中的资金投入、用地保障、生态保护等问题", false⟩
theorem rule_c24229e3dc52_4 (xs : List Entry) :
    review check_c24229e3dc52_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c24229e3dc52_4 x :=
  witness _ _
example : tests check_c24229e3dc52_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第十三条（节选）　县级以上人民政府水行政主管部门应当组织河道管理人员定期对河道堤防进行巡查，及时消除人为和自然原因造成的隐患，修复片堤、滑坡等险段。
县级以上职责
-/
def check_01dab53e3469_13 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "组织河道管理人员定期对河道堤防进行巡查，及时消除人为和自然原因造成的隐患，修复片堤、滑坡等险段", false⟩
theorem rule_01dab53e3469_13 (xs : List Entry) :
    review check_01dab53e3469_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01dab53e3469_13 x :=
  witness _ _
example : tests check_01dab53e3469_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第七条（节选）　县级以上人民政府测绘地理信息主管部门应当会同本级人民政府其他有关部门，根据国家和上一级人民政府的基础测绘规划及本行政区域的实际情况，组织编制本行政区域的基础测绘规划，报本级人民政府批准后组织实施。
县级以上职责
-/
def check_6d08c8f9923f_7 : Rule := ⟨.countyUp, "县级以上人民政府测绘地理信息主管部门", "会同本级人民政府其他有关部门，根据国家和上一级人民政府的基础测绘规划及本行政区域的实际情况，组织编制本行政区域的基础测绘规划，报本级人民政府批准后组织实施", false⟩
theorem rule_6d08c8f9923f_7 (xs : List Entry) :
    review check_6d08c8f9923f_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d08c8f9923f_7 x :=
  witness _ _
example : tests check_6d08c8f9923f_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第六条（节选）　各级人民政府、有关部门应当组织开展经常性的消防宣传教育，提高公民的消防安全意识。
各级职责
-/
def check_25a3e998ed82_6 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "组织开展经常性的消防宣传教育，提高公民的消防安全意识", false⟩
theorem rule_25a3e998ed82_6 (xs : List Entry) :
    review check_25a3e998ed82_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_25a3e998ed82_6 x :=
  witness _ _
example : tests check_25a3e998ed82_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第九条（节选）　各级人民政府应当在消防宣传周集中组织开展消防安全宣传教育活动。
各级职责
-/
def check_25a3e998ed82_9 : Rule := ⟨.localLevels, "各级人民政府", "在消防宣传周集中组织开展消防安全宣传教育活动", false⟩
theorem rule_25a3e998ed82_9 (xs : List Entry) :
    review check_25a3e998ed82_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_25a3e998ed82_9 x :=
  witness _ _
example : tests check_25a3e998ed82_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第十条（节选）　县级以上人民政府应当与本级人民政府有关部门以及下级人民政府签订消防工作目标责任书，实施消防安全责任考评。
县级以上职责
-/
def check_25a3e998ed82_10 : Rule := ⟨.countyUp, "县级以上人民政府", "与本级人民政府有关部门以及下级人民政府签订消防工作目标责任书，实施消防安全责任考评", false⟩
theorem rule_25a3e998ed82_10 (xs : List Entry) :
    review check_25a3e998ed82_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_25a3e998ed82_10 x :=
  witness _ _
example : tests check_25a3e998ed82_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第五条（节选）　县级以上人民政府渔业行政主管部门应当为渔业生产者提供科技、信息和咨询等方面的服务。
县级以上职责
-/
def check_cd30c5ab4628_5 : Rule := ⟨.countyUp, "县级以上人民政府渔业行政主管部门", "为渔业生产者提供科技、信息和咨询等方面的服务", false⟩
theorem rule_cd30c5ab4628_5 (xs : List Entry) :
    review check_cd30c5ab4628_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd30c5ab4628_5 x :=
  witness _ _
example : tests check_cd30c5ab4628_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第十八条（节选）　县级以上人民政府林业草原、自然资源、水行政、住房城乡建设、生态环境、农业农村主管部门应当按照职责分工，综合运用信息化手段，加强对湿地的保护、修复、利用等活动进行监督检查，依法查处破坏湿地的违法行为。
县级以上职责
-/
def check_09d8848d4898_18 : Rule := ⟨.countyUp, "县级以上人民政府林业草原、自然资源、水行政、住房城乡建设、生态环境、农业农村主管部门", "按照职责分工，综合运用信息化手段，加强对湿地的保护、修复、利用等活动进行监督检查，依法查处破坏湿地的违法行为", false⟩
theorem rule_09d8848d4898_18 (xs : List Entry) :
    review check_09d8848d4898_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09d8848d4898_18 x :=
  witness _ _
example : tests check_09d8848d4898_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当在各自职责范围内，做好燃气管理工作。
县级以上职责
-/
def check_9211ee88d043_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "在各自职责范围内，做好燃气管理工作", false⟩
theorem rule_9211ee88d043_4 (xs : List Entry) :
    review check_9211ee88d043_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9211ee88d043_4 x :=
  witness _ _
example : tests check_9211ee88d043_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第三十八条（节选）　县级以上人民政府物业主管部门应当逐步建立业主决策信息平台，供业主和业主大会免费使用。
县级以上职责
-/
def check_98bb4f2a7df6_38 : Rule := ⟨.countyUp, "县级以上人民政府物业主管部门", "逐步建立业主决策信息平台，供业主和业主大会免费使用", false⟩
theorem rule_98bb4f2a7df6_38 (xs : List Entry) :
    review check_98bb4f2a7df6_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98bb4f2a7df6_38 x :=
  witness _ _
example : tests check_98bb4f2a7df6_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第六条（节选）　乡镇人民政府和街道办事处应当根据献血工作计划，动员、组织本辖区内的适龄公民参加献血。
乡镇和街道职责
-/
def check_470db5baf8b0_6 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "根据献血工作计划，动员、组织本辖区内的适龄公民参加献血", false⟩
theorem rule_470db5baf8b0_6 (xs : List Entry) :
    review check_470db5baf8b0_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_470db5baf8b0_6 x :=
  witness _ _
example : tests check_470db5baf8b0_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
