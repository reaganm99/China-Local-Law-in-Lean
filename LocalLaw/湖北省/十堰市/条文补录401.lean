import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第七条（节选）　未按照林地权属性质划分部门管理职责的，应当由指定的主管部门负责保护管理。
条件义务
-/
def check_7adbee12c46d_7 : Clause := .duty "未按照林地权属性质划分部门管理职责的" "" "由指定的主管部门负责保护管理"
theorem rule_7adbee12c46d_7 (f : Key → Fact) :
    evaluate check_7adbee12c46d_7 f = .opposed ↔ Opposed check_7adbee12c46d_7 f :=
  opposed_iff _ _
example : probes check_7adbee12c46d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第三十条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_e85621a53e60_30 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_e85621a53e60_30 (f : Key → Fact) :
    evaluate check_e85621a53e60_30 f = .opposed ↔ Opposed check_e85621a53e60_30 f :=
  opposed_iff _ _
example : probes check_e85621a53e60_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第五十一条（节选）　法规部分条文被修改的，应当公布新的法规文本。
条件义务
-/
def check_e85621a53e60_51 : Clause := .duty "法规部分条文被修改的" "" "公布新的法规文本"
theorem rule_e85621a53e60_51 (f : Key → Fact) :
    evaluate check_e85621a53e60_51 f = .opposed ↔ Opposed check_e85621a53e60_51 f :=
  opposed_iff _ _
example : probes check_e85621a53e60_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第五十二条（节选）　法规明确要求有关机关对专门事项作出配套规定的，有关机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_e85621a53e60_52 : Clause := .duty "法规明确要求有关机关对专门事项作出配套规定的" "有关机关" "自法规施行之日起一年内作出规定"
theorem rule_e85621a53e60_52 (f : Key → Fact) :
    evaluate check_e85621a53e60_52 f = .opposed ↔ Opposed check_e85621a53e60_52 f :=
  opposed_iff _ _
example : probes check_e85621a53e60_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第五十四条（节选）　制定和修改后的法规实施满一定期限的，法规实施机关应当向常务委员会报告法规实施情况。
条件义务
-/
def check_e85621a53e60_54 : Clause := .duty "制定和修改后的法规实施满一定期限的" "法规实施机关" "向常务委员会报告法规实施情况"
theorem rule_e85621a53e60_54 (f : Key → Fact) :
    evaluate check_e85621a53e60_54 f = .opposed ↔ Opposed check_e85621a53e60_54 f :=
  opposed_iff _ _
example : probes check_e85621a53e60_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第四十一条（节选）　业主自行管理住宅小区物业的，应当在街道办事处、乡镇人民政府以及房屋主管部门指导下制定自行管理方案。
条件义务
-/
def check_2c1429b4073b_41 : Clause := .duty "业主自行管理住宅小区物业的" "" "在街道办事处、乡镇人民政府以及房屋主管部门指导下制定自行管理方案"
theorem rule_2c1429b4073b_41 (f : Key → Fact) :
    evaluate check_2c1429b4073b_41 f = .opposed ↔ Opposed check_2c1429b4073b_41 f :=
  opposed_iff _ _
example : probes check_2c1429b4073b_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第八条（节选）　相关职能部门应当依法及时调查处理，并将处理结果告知举报人。
并列义务
-/
def check_2fa121d39c19_8 : Clause := .both "相关职能部门" "依法及时调查处理" "将处理结果告知举报人"
theorem rule_2fa121d39c19_8 (f : Key → Fact) :
    evaluate check_2fa121d39c19_8 f = .opposed ↔ Opposed check_2fa121d39c19_8 f :=
  opposed_iff _ _
example : probes check_2fa121d39c19_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第二十二条（节选）　画面污损、字体残缺、灯光显示不完整等影响市容环境或者年久失修、破损松动等有安全隐患的，应当及时维修或者更换。
条件义务
-/
def check_cc817380cd62_22 : Clause := .duty "画面污损、字体残缺、灯光显示不完整等影响市容环境或者年久失修、破损松动等有安全隐患的" "" "及时维修或者更换"
theorem rule_cc817380cd62_22 (f : Key → Fact) :
    evaluate check_cc817380cd62_22 f = .opposed ↔ Opposed check_cc817380cd62_22 f :=
  opposed_iff _ _
example : probes check_cc817380cd62_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第二十八条（节选）　利用城乡公共设施、公共交通工具及其设施发布户外广告的，应当增加公益广告的宣传内容。
条件义务
-/
def check_cc817380cd62_28 : Clause := .duty "利用城乡公共设施、公共交通工具及其设施发布户外广告的" "" "增加公益广告的宣传内容"
theorem rule_cc817380cd62_28 (f : Key → Fact) :
    evaluate check_cc817380cd62_28 f = .opposed ↔ Opposed check_cc817380cd62_28 f :=
  opposed_iff _ _
example : probes check_cc817380cd62_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第三十三条（节选）　举报内容查证属实的，应当给予投诉举报人奖励。
条件义务
-/
def check_9ac9a2dbc9d8_33 : Clause := .duty "举报内容查证属实的" "" "给予投诉举报人奖励"
theorem rule_9ac9a2dbc9d8_33 (f : Key → Fact) :
    evaluate check_9ac9a2dbc9d8_33 f = .opposed ↔ Opposed check_9ac9a2dbc9d8_33 f :=
  opposed_iff _ _
example : probes check_9ac9a2dbc9d8_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第三十四条（节选）　扬尘污染防治监督管理部门应当将产生扬尘污染的单位和个人的相关违法信息录入社会信用信息服务平台，并依法及时向社会公布。
并列义务
-/
def check_9ac9a2dbc9d8_34 : Clause := .both "扬尘污染防治监督管理部门" "将产生扬尘污染的单位和个人的相关违法信息录入社会信用信息服务平台" "依法及时向社会公布"
theorem rule_9ac9a2dbc9d8_34 (f : Key → Fact) :
    evaluate check_9ac9a2dbc9d8_34 f = .opposed ↔ Opposed check_9ac9a2dbc9d8_34 f :=
  opposed_iff _ _
example : probes check_9ac9a2dbc9d8_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第十三条（节选）　武当山古建筑已经全部毁坏的，应当实施遗址保护。
条件义务
-/
def check_9e6c0abf6ecb_13 : Clause := .duty "武当山古建筑已经全部毁坏的" "" "实施遗址保护"
theorem rule_9e6c0abf6ecb_13 (f : Key → Fact) :
    evaluate check_9e6c0abf6ecb_13 f = .opposed ↔ Opposed check_9e6c0abf6ecb_13 f :=
  opposed_iff _ _
example : probes check_9e6c0abf6ecb_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第二十一条（节选）　对文物进行复制和拓印等活动的，应当依法报请批准。
条件义务
-/
def check_9e6c0abf6ecb_21 : Clause := .duty "对文物进行复制和拓印等活动的" "" "依法报请批准"
theorem rule_9e6c0abf6ecb_21 (f : Key → Fact) :
    evaluate check_9e6c0abf6ecb_21 f = .opposed ↔ Opposed check_9e6c0abf6ecb_21 f :=
  opposed_iff _ _
example : probes check_9e6c0abf6ecb_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第十一条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_0a8b83b4af27_11 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_0a8b83b4af27_11 (f : Key → Fact) :
    evaluate check_0a8b83b4af27_11 f = .opposed ↔ Opposed check_0a8b83b4af27_11 f :=
  opposed_iff _ _
example : probes check_0a8b83b4af27_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第四十一条（节选）　燃气经营者发现用户燃气设施存在安全隐患的，应当立即告知用户并协助用户进行整改。
条件义务
-/
def check_0a8b83b4af27_41 : Clause := .duty "燃气经营者发现用户燃气设施存在安全隐患的" "" "立即告知用户并协助用户进行整改"
theorem rule_0a8b83b4af27_41 (f : Key → Fact) :
    evaluate check_0a8b83b4af27_41 f = .opposed ↔ Opposed check_0a8b83b4af27_41 f :=
  opposed_iff _ _
example : probes check_0a8b83b4af27_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第三十八条（节选）　使用财政性资金进行采购的，应当优先采购和使用节能、节水、节地、节材、节矿等有利于保护生态环境的产品、设备、设施和服务。
条件义务
-/
def check_c55f873407d4_38 : Clause := .duty "使用财政性资金进行采购的" "" "优先采购和使用节能、节水、节地、节材、节矿等有利于保护生态环境的产品、设备、设施和服务"
theorem rule_c55f873407d4_38 (f : Key → Fact) :
    evaluate check_c55f873407d4_38 f = .opposed ↔ Opposed check_c55f873407d4_38 f :=
  opposed_iff _ _
example : probes check_c55f873407d4_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
