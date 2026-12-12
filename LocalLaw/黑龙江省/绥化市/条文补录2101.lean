import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第二十五条（节选）　各级人民政府及其相关部门可以采取建设人行立体过街通道、错时上下学等措施，减少中小学生上下学时段交通拥堵问题。
许可条件与方式
-/
def check_3b7ebb80b7b3_25 : Rule := ⟨.may, none, some "各级人民政府及其相关部门", .method "采取建设人行立体过街通道、错时上下学等措施", "减少中小学生上下学时段交通拥堵问题"⟩
theorem rule_3b7ebb80b7b3_25 (e : Evidence) :
    review check_3b7ebb80b7b3_25 e = .allowed ↔ established check_3b7ebb80b7b3_25 e :=
  established_iff check_3b7ebb80b7b3_25 e
example : tests check_3b7ebb80b7b3_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第二十一条（节选）　市人民代表大会专门委员会、常务委员会法制工作机构可以根据工作需要，对立法建议项目进行调研、评估、论证，并提出是否列入立法规划和立法计划的意见，提请主任会议研究决定。
许可条件与依据
-/
def check_6afa2c987780_21 : Rule := ⟨.may, none, some "市人民代表大会专门委员会、常务委员会法制工作机构", .basis "根据工作需要", "对立法建议项目进行调研、评估、论证，并提出是否列入立法规划和立法计划的意见，提请主任会议研究决定"⟩
theorem rule_6afa2c987780_21 (e : Evidence) :
    review check_6afa2c987780_21 e = .allowed ↔ established check_6afa2c987780_21 e :=
  established_iff check_6afa2c987780_21 e
example : tests check_6afa2c987780_21 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第三十七条（节选）　有关的专门委员会审议地方性法规案时，可以邀请提案人、其他专门委员会的成员和常务委员会法制工作机构有关人员列席会议，发表意见。
许可条件与完整事项
-/
def check_6afa2c987780_37 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请提案人、其他专门委员会的成员和常务委员会法制工作机构有关人员列席会议，发表意见"⟩
theorem rule_6afa2c987780_37 (e : Evidence) :
    review check_6afa2c987780_37 e = .allowed ↔ established check_6afa2c987780_37 e :=
  established_iff check_6afa2c987780_37 e
example : tests check_6afa2c987780_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第四十九条（节选）　专门委员会审议地方性法规案时，可以邀请提案人、其他专门委员会组成人员和常务委员会法制工作机构有关人员列席会议，发表意见。
许可条件与完整事项
-/
def check_6afa2c987780_49 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请提案人、其他专门委员会组成人员和常务委员会法制工作机构有关人员列席会议，发表意见"⟩
theorem rule_6afa2c987780_49 (e : Evidence) :
    review check_6afa2c987780_49 e = .allowed ↔ established check_6afa2c987780_49 e :=
  established_iff check_6afa2c987780_49 e
example : tests check_6afa2c987780_49 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文节选
第十五条（节选）　生态环境、农业农村、林业和草原等主管部门可以根据畜禽养殖污染防治需要，对畜禽粪污经无害化处理后还田利用的农用地、林地进行土壤环境监测，提高土壤污染风险管控能力。
许可条件与依据
-/
def check_7b4c070c6a9b_15 : Rule := ⟨.may, none, some "生态环境、农业农村、林业和草原等主管部门", .basis "根据畜禽养殖污染防治需要", "对畜禽粪污经无害化处理后还田利用的农用地、林地进行土壤环境监测，提高土壤污染风险管控能力"⟩
theorem rule_7b4c070c6a9b_15 (e : Evidence) :
    review check_7b4c070c6a9b_15 e = .allowed ↔ established check_7b4c070c6a9b_15 e :=
  established_iff check_7b4c070c6a9b_15 e
example : tests check_7b4c070c6a9b_15 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
