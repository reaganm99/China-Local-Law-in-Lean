import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第二十七条（节选）　高等学校、科研机构、职业学校（含技工院校）等事业单位可以聘请具有创新实践经验的企业家、科研人才和技术技能人才担任兼职教师或者兼职研究员。
主体许可行为
-/
def check_f33efc3ecf96_27 : Rule := ⟨.may, none, some "高等学校、科研机构、职业学校（含技工院校）等事业单位", "聘请具有创新实践经验的企业家、科研人才和技术技能人才担任兼职教师或者兼职研究员"⟩
theorem rule_f33efc3ecf96_27 (x : Request) :
    basis check_f33efc3ecf96_27 x = .allowed ↔ established check_f33efc3ecf96_27 x :=
  basis_iff check_f33efc3ecf96_27 x
example : tests check_f33efc3ecf96_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文节选
第三十三条（节选）　单位可以制定奖励和报酬规定或者与科研人员约定奖励和报酬的方式、数额、时限。
主体许可行为
-/
def check_f33efc3ecf96_33 : Rule := ⟨.may, none, some "单位", "制定奖励和报酬规定或者与科研人员约定奖励和报酬的方式、数额、时限"⟩
theorem rule_f33efc3ecf96_33 (x : Request) :
    basis check_f33efc3ecf96_33 x = .allowed ↔ established check_f33efc3ecf96_33 x :=
  basis_iff check_f33efc3ecf96_33 x
example : tests check_f33efc3ecf96_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第五十一条（节选）　常务委员会会议审议地方性法规案时，可以要求有关机关、组织派人到会介绍情况。
条件许可行为
-/
def check_e7f25b64f67b_51 : Rule := ⟨.may, some "常务委员会会议审议地方性法规案时", none, "要求有关机关、组织派人到会介绍情况"⟩
theorem rule_e7f25b64f67b_51 (x : Request) :
    basis check_e7f25b64f67b_51 x = .allowed ↔ established check_e7f25b64f67b_51 x :=
  basis_iff check_e7f25b64f67b_51 x
example : tests check_e7f25b64f67b_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第七十条（节选）　需要对本市多部地方性法规进行集中修改、废止的，可以一并提出有关建议。
条件许可行为
-/
def check_e7f25b64f67b_70 : Rule := ⟨.may, some "需要对本市多部地方性法规进行集中修改、废止的", none, "一并提出有关建议"⟩
theorem rule_e7f25b64f67b_70 (x : Request) :
    basis check_e7f25b64f67b_70 x = .allowed ↔ established check_e7f25b64f67b_70 x :=
  basis_iff check_e7f25b64f67b_70 x
example : tests check_e7f25b64f67b_70 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第七十三条（节选）　常务委员会可以聘请立法咨询专家为专门委员会、常务委员会有关工作机构开展立法相关工作提供咨询论证意见。
主体许可行为
-/
def check_e7f25b64f67b_73 : Rule := ⟨.may, none, some "常务委员会", "聘请立法咨询专家为专门委员会、常务委员会有关工作机构开展立法相关工作提供咨询论证意见"⟩
theorem rule_e7f25b64f67b_73 (x : Request) :
    basis check_e7f25b64f67b_73 x = .allowed ↔ established check_e7f25b64f67b_73 x :=
  basis_iff check_e7f25b64f67b_73 x
example : tests check_e7f25b64f67b_73 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河源市新丰江水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210638a63363d
原文节选
第十条（节选）　任何单位和个人可以通过12345政务服务便民热线等方式对污染新丰江水库水质的行为进行举报。
主体许可行为
-/
def check_55b6f8f85cc9_10 : Rule := ⟨.may, none, some "任何单位和个人", "通过12345政务服务便民热线等方式对污染新丰江水库水质的行为进行举报"⟩
theorem rule_55b6f8f85cc9_10 (x : Request) :
    basis check_55b6f8f85cc9_10 x = .allowed ↔ established check_55b6f8f85cc9_10 x :=
  basis_iff check_55b6f8f85cc9_10 x
example : tests check_55b6f8f85cc9_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第十一条（节选）　各行业主管部门制作预警信息后，可以委托属地突发事件预警信息发布中心统一发布。
条件许可行为
-/
def check_6d983bd94006_11 : Rule := ⟨.may, some "各行业主管部门制作预警信息后", none, "委托属地突发事件预警信息发布中心统一发布"⟩
theorem rule_6d983bd94006_11 (x : Request) :
    basis check_6d983bd94006_11 x = .allowed ↔ established check_6d983bd94006_11 x :=
  basis_iff check_6d983bd94006_11 x
example : tests check_6d983bd94006_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第十五条（节选）　县（区）文化行政主管部门可以报请当地人民政府通知公安机关协助保护现场。
主体许可行为
-/
def check_3639ae57cd04_15 : Rule := ⟨.may, none, some "县（区）文化行政主管部门", "报请当地人民政府通知公安机关协助保护现场"⟩
theorem rule_3639ae57cd04_15 (x : Request) :
    basis check_3639ae57cd04_15 x = .allowed ↔ established check_3639ae57cd04_15 x :=
  basis_iff check_3639ae57cd04_15 x
example : tests check_3639ae57cd04_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
