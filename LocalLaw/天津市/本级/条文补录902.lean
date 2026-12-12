import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第二十一条（节选）　公安机关交通管理部门对社会公众提供的视听资料等证据材料进行调查核实后，可以对违法机动车的所有人或者管理人依法予以处罚；
条件许可行为
-/
def check_a97898b6f428_21 : Rule := ⟨.may, some "公安机关交通管理部门对社会公众提供的视听资料等证据材料进行调查核实后", none, "对违法机动车的所有人或者管理人依法予以处罚"⟩
theorem rule_a97898b6f428_21 (x : Request) :
    basis check_a97898b6f428_21 x = .allowed ↔ established check_a97898b6f428_21 x :=
  basis_iff check_a97898b6f428_21 x
example : tests check_a97898b6f428_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第三十三条（节选）　任何单位和个人有权对破坏长城的行为进行投诉、举报。
主体权利行使
-/
def check_64f87b800f49_33 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏长城的行为进行投诉、举报"⟩
theorem rule_64f87b800f49_33 (x : Request) :
    basis check_64f87b800f49_33 x = .entitled ↔ established check_64f87b800f49_33 x :=
  basis_iff check_64f87b800f49_33 x
example : tests check_64f87b800f49_33 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第十九条（节选）　情况特殊时，市防汛抗旱指挥机构可以决定提前进入或者延长防汛期。
条件许可行为
-/
def check_9a1738c56eb8_19 : Rule := ⟨.may, some "情况特殊时", some "市防汛抗旱指挥机构", "决定提前进入或者延长防汛期"⟩
theorem rule_9a1738c56eb8_19 (x : Request) :
    basis check_9a1738c56eb8_19 x = .allowed ↔ established check_9a1738c56eb8_19 x :=
  basis_iff check_9a1738c56eb8_19 x
example : tests check_9a1738c56eb8_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第十六条（节选）　院前医疗急救人员无法与急救电话呼叫人取得联系或者无法进入事发现场开展急救的，可以向公安、消防救援等部门请求帮助。
条件许可行为
-/
def check_846e66bfed8a_16 : Rule := ⟨.may, some "院前医疗急救人员无法与急救电话呼叫人取得联系或者无法进入事发现场开展急救的", none, "向公安、消防救援等部门请求帮助"⟩
theorem rule_846e66bfed8a_16 (x : Request) :
    basis check_846e66bfed8a_16 x = .allowed ↔ established check_846e66bfed8a_16 x :=
  basis_iff check_846e66bfed8a_16 x
example : tests check_846e66bfed8a_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第二十一条（节选）　院前医疗急救人员可以将院前医疗急救服务过程中产生的医疗废物交由送诊医疗机构按照国家有关规定处置。
主体许可行为
-/
def check_846e66bfed8a_21 : Rule := ⟨.may, none, some "院前医疗急救人员", "将院前医疗急救服务过程中产生的医疗废物交由送诊医疗机构按照国家有关规定处置"⟩
theorem rule_846e66bfed8a_21 (x : Request) :
    basis check_846e66bfed8a_21 x = .allowed ↔ established check_846e66bfed8a_21 x :=
  basis_iff check_846e66bfed8a_21 x
example : tests check_846e66bfed8a_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第三十二条（节选）　救护车执行院前医疗急救任务时，可以使用警报器、标志灯具；
条件许可行为
-/
def check_846e66bfed8a_32 : Rule := ⟨.may, some "救护车执行院前医疗急救任务时", none, "使用警报器、标志灯具"⟩
theorem rule_846e66bfed8a_32 (x : Request) :
    basis check_846e66bfed8a_32 x = .allowed ↔ established check_846e66bfed8a_32 x :=
  basis_iff check_846e66bfed8a_32 x
example : tests check_846e66bfed8a_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第四十四条（节选）　任何人发现他人有急救需要的，可以协助拨打院前医疗急救呼叫电话。
条件许可行为
-/
def check_846e66bfed8a_44 : Rule := ⟨.may, some "任何人发现他人有急救需要的", none, "协助拨打院前医疗急救呼叫电话"⟩
theorem rule_846e66bfed8a_44 (x : Request) :
    basis check_846e66bfed8a_44 x = .allowed ↔ established check_846e66bfed8a_44 x :=
  basis_iff check_846e66bfed8a_44 x
example : tests check_846e66bfed8a_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第七条（节选）　其他有关部门可以对其工作领域内的非物质文化遗产进行调查。
主体许可行为
-/
def check_15cc1f10c5cf_7 : Rule := ⟨.may, none, some "其他有关部门", "对其工作领域内的非物质文化遗产进行调查"⟩
theorem rule_15cc1f10c5cf_7 (x : Request) :
    basis check_15cc1f10c5cf_7 x = .allowed ↔ established check_15cc1f10c5cf_7 x :=
  basis_iff check_15cc1f10c5cf_7 x
example : tests check_15cc1f10c5cf_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第三十二条（节选）　公安机关在对未成年人进行矫治教育时，可以根据需要邀请学校、居民委员会、村民委员会以及社会工作服务机构等社会组织参与。
条件许可行为
-/
def check_7748fcb17c58_32 : Rule := ⟨.may, some "公安机关在对未成年人进行矫治教育时", none, "根据需要邀请学校、居民委员会、村民委员会以及社会工作服务机构等社会组织参与"⟩
theorem rule_7748fcb17c58_32 (x : Request) :
    basis check_7748fcb17c58_32 x = .allowed ↔ established check_7748fcb17c58_32 x :=
  basis_iff check_7748fcb17c58_32 x
example : tests check_7748fcb17c58_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第四十一条（节选）　未成年人及其父母或者其他监护人对本章规定的行政决定不服的，可以依法提起行政复议或者行政诉讼。
条件许可行为
-/
def check_7748fcb17c58_41 : Rule := ⟨.may, some "未成年人及其父母或者其他监护人对本章规定的行政决定不服的", none, "依法提起行政复议或者行政诉讼"⟩
theorem rule_7748fcb17c58_41 (x : Request) :
    basis check_7748fcb17c58_41 x = .allowed ↔ established check_7748fcb17c58_41 x :=
  basis_iff check_7748fcb17c58_41 x
example : tests check_7748fcb17c58_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第七十九条（节选）　网络食品交易第三方平台多次出现入网食品经营者违法经营或者入网食品经营者的违法经营行为造成严重后果的，食品安全监督管理部门可以对平台提供者的法定代表人或者主要负责人进行责任约谈。
条件许可行为
-/
def check_19272fb95564_79 : Rule := ⟨.may, some "网络食品交易第三方平台多次出现入网食品经营者违法经营或者入网食品经营者的违法经营行为造成严重后果的", some "食品安全监督管理部门", "对平台提供者的法定代表人或者主要负责人进行责任约谈"⟩
theorem rule_19272fb95564_79 (x : Request) :
    basis check_19272fb95564_79 x = .allowed ↔ established check_19272fb95564_79 x :=
  basis_iff check_19272fb95564_79 x
example : tests check_19272fb95564_79 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
