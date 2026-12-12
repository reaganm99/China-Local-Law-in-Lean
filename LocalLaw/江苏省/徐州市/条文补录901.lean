import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
原文节选
第十九条（节选）　市人民代表大会常务委员会可以对承办单位办理代表建议、批评和意见工作的情况进行监督和检查。
主体许可行为
-/
def check_521b9a902060_19 : Rule := ⟨.may, none, some "市人民代表大会常务委员会", "对承办单位办理代表建议、批评和意见工作的情况进行监督和检查"⟩
theorem rule_521b9a902060_19 (x : Request) :
    basis check_521b9a902060_19 x = .allowed ↔ established check_521b9a902060_19 x :=
  basis_iff check_521b9a902060_19 x
example : tests check_521b9a902060_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第三条（节选）　市人民政府、市中级人民法院和市人民检察院可以提请市人大常委会组织执法检查。
主体许可行为
-/
def check_a9f430f5395c_3 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院和市人民检察院", "提请市人大常委会组织执法检查"⟩
theorem rule_a9f430f5395c_3 (x : Request) :
    basis check_a9f430f5395c_3 x = .allowed ↔ established check_a9f430f5395c_3 x :=
  basis_iff check_a9f430f5395c_3 x
example : tests check_a9f430f5395c_3 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第五条（节选）　市人大常委会在组织执法检查时，可以委托县（市）、区人大常委会就有关法律法规在本行政区域内的实施情况开展执法检查。
条件许可行为
-/
def check_a9f430f5395c_5 : Rule := ⟨.may, some "市人大常委会在组织执法检查时", none, "委托县（市）、区人大常委会就有关法律法规在本行政区域内的实施情况开展执法检查"⟩
theorem rule_a9f430f5395c_5 (x : Request) :
    basis check_a9f430f5395c_5 x = .allowed ↔ established check_a9f430f5395c_5 x :=
  basis_iff check_a9f430f5395c_5 x
example : tests check_a9f430f5395c_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第十九条（节选）　市人大常委会可以对执法检查中发现的有关问题作出决议。
主体许可行为
-/
def check_a9f430f5395c_19 : Rule := ⟨.may, none, some "市人大常委会", "对执法检查中发现的有关问题作出决议"⟩
theorem rule_a9f430f5395c_19 (x : Request) :
    basis check_a9f430f5395c_19 x = .allowed ↔ established check_a9f430f5395c_19 x :=
  basis_iff check_a9f430f5395c_19 x
example : tests check_a9f430f5395c_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3a5ef22b1
原文节选
第二十三条（节选）　县（市）、区人大常委会可以根据本办法作出相应决定。
主体许可行为
-/
def check_a9f430f5395c_23 : Rule := ⟨.may, none, some "县（市）、区人大常委会", "根据本办法作出相应决定"⟩
theorem rule_a9f430f5395c_23 (x : Request) :
    basis check_a9f430f5395c_23 x = .allowed ↔ established check_a9f430f5395c_23 x :=
  basis_iff check_a9f430f5395c_23 x
example : tests check_a9f430f5395c_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第十条（节选）　能够分割、独立使用的，可以划定为不同的住宅物业管理区域。
条件许可行为
-/
def check_80715d826da0_10 : Rule := ⟨.may, some "能够分割、独立使用的", none, "划定为不同的住宅物业管理区域"⟩
theorem rule_80715d826da0_10 (x : Request) :
    basis check_80715d826da0_10 x = .allowed ↔ established check_80715d826da0_10 x :=
  basis_iff check_80715d826da0_10 x
example : tests check_80715d826da0_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第二十七条（节选）　业主委员会取得备案证明后，可以依法申请刻制印章、开立银行账户。
条件许可行为
-/
def check_80715d826da0_27 : Rule := ⟨.may, some "业主委员会取得备案证明后", none, "依法申请刻制印章、开立银行账户"⟩
theorem rule_80715d826da0_27 (x : Request) :
    basis check_80715d826da0_27 x = .allowed ↔ established check_80715d826da0_27 x :=
  basis_iff check_80715d826da0_27 x
example : tests check_80715d826da0_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第四十五条（节选）　物业服务企业可以按照有关规定申请相应优惠扶持政策。
主体许可行为
-/
def check_80715d826da0_45 : Rule := ⟨.may, none, some "物业服务企业", "按照有关规定申请相应优惠扶持政策"⟩
theorem rule_80715d826da0_45 (x : Request) :
    basis check_80715d826da0_45 x = .allowed ↔ established check_80715d826da0_45 x :=
  basis_iff check_80715d826da0_45 x
example : tests check_80715d826da0_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文节选
第五十五条（节选）　拒不退出或者移交的，业主委员会可以请求物业所在地公安机关给予协助；
条件许可行为
-/
def check_80715d826da0_55 : Rule := ⟨.may, some "拒不退出或者移交的", some "业主委员会", "请求物业所在地公安机关给予协助"⟩
theorem rule_80715d826da0_55 (x : Request) :
    basis check_80715d826da0_55 x = .allowed ↔ established check_80715d826da0_55 x :=
  basis_iff check_80715d826da0_55 x
example : tests check_80715d826da0_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第十条（节选）　依法收回的闲置土地符合规划要求的，可以优先用于停车场用地。
条件许可行为
-/
def check_afc6089e8fc8_10 : Rule := ⟨.may, some "依法收回的闲置土地符合规划要求的", none, "优先用于停车场用地"⟩
theorem rule_afc6089e8fc8_10 (x : Request) :
    basis check_afc6089e8fc8_10 x = .allowed ↔ established check_afc6089e8fc8_10 x :=
  basis_iff check_afc6089e8fc8_10 x
example : tests check_afc6089e8fc8_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第二十五条（节选）　超过约定时段未驶离的，停车场经营管理者有权终止约定的停车服务。
条件权利行使
-/
def check_afc6089e8fc8_25 : Rule := ⟨.right, some "超过约定时段未驶离的", some "停车场经营管理者", "终止约定的停车服务"⟩
theorem rule_afc6089e8fc8_25 (x : Request) :
    basis check_afc6089e8fc8_25 x = .entitled ↔ established check_afc6089e8fc8_25 x :=
  basis_iff check_afc6089e8fc8_25 x
example : tests check_afc6089e8fc8_25 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第三十六条（节选）　任何单位和个人有权对违反停车场规划、建设、使用和管理规定的行为予以举报。
主体权利行使
-/
def check_afc6089e8fc8_36 : Rule := ⟨.right, none, some "任何单位和个人", "对违反停车场规划、建设、使用和管理规定的行为予以举报"⟩
theorem rule_afc6089e8fc8_36 (x : Request) :
    basis check_afc6089e8fc8_36 x = .entitled ↔ established check_afc6089e8fc8_36 x :=
  basis_iff check_afc6089e8fc8_36 x
example : tests check_afc6089e8fc8_36 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第十条（节选）　已经依法办理登记的，可以继续饲养。
条件许可行为
-/
def check_eec5fca10179_10 : Rule := ⟨.may, some "已经依法办理登记的", none, "继续饲养"⟩
theorem rule_eec5fca10179_10 (x : Request) :
    basis check_eec5fca10179_10 x = .allowed ↔ established check_eec5fca10179_10 x :=
  basis_iff check_eec5fca10179_10 x
example : tests check_eec5fca10179_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第十九条（节选）　公安、农业农村等部门可以派驻人员提供养犬登记、免疫等服务。
主体许可行为
-/
def check_eec5fca10179_19 : Rule := ⟨.may, none, some "公安、农业农村等部门", "派驻人员提供养犬登记、免疫等服务"⟩
theorem rule_eec5fca10179_19 (x : Request) :
    basis check_eec5fca10179_19 x = .allowed ↔ established check_eec5fca10179_19 x :=
  basis_iff check_eec5fca10179_19 x
example : tests check_eec5fca10179_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第三十六条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_c2deb917b3d7_36 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_c2deb917b3d7_36 (x : Request) :
    basis check_c2deb917b3d7_36 x = .allowed ↔ established check_c2deb917b3d7_36 x :=
  basis_iff check_c2deb917b3d7_36 x
example : tests check_c2deb917b3d7_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第六十八条（节选）　有关专门委员会、常务委员会工作机构可以组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_c2deb917b3d7_68 : Rule := ⟨.may, none, some "有关专门委员会、常务委员会工作机构", "组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_c2deb917b3d7_68 (x : Request) :
    basis check_c2deb917b3d7_68 x = .allowed ↔ established check_c2deb917b3d7_68 x :=
  basis_iff check_c2deb917b3d7_68 x
example : tests check_c2deb917b3d7_68 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文节选
第五十条（节选）　未申请验基础继续建设的，自然资源和规划主管部门可以处一千元以上五千元以下罚款。
条件许可行为
-/
def check_759c76a728db_50 : Rule := ⟨.may, some "未申请验基础继续建设的", some "自然资源和规划主管部门", "处一千元以上五千元以下罚款"⟩
theorem rule_759c76a728db_50 (x : Request) :
    basis check_759c76a728db_50 x = .allowed ↔ established check_759c76a728db_50 x :=
  basis_iff check_759c76a728db_50 x
example : tests check_759c76a728db_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第九条（节选）　堤坝发生崩塌或者随时可能发生崩塌等紧急情况时，市、县（市）、区人民政府有权在其管辖范围内调用物资、设备、交通运输工具和人力应急抢险。
条件权利行使
-/
def check_84b1cc281337_9 : Rule := ⟨.right, some "堤坝发生崩塌或者随时可能发生崩塌等紧急情况时", some "市、县（市）、区人民政府", "在其管辖范围内调用物资、设备、交通运输工具和人力应急抢险"⟩
theorem rule_84b1cc281337_9 (x : Request) :
    basis check_84b1cc281337_9 x = .entitled ↔ established check_84b1cc281337_9 x :=
  basis_iff check_84b1cc281337_9 x
example : tests check_84b1cc281337_9 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第四十二条（节选）　社会应急救援队伍配合政府开展应急救援、应急演练等相关应急救援工作的，可以给予适当经费补助。
条件许可行为
-/
def check_5de143724a26_42 : Rule := ⟨.may, some "社会应急救援队伍配合政府开展应急救援、应急演练等相关应急救援工作的", none, "给予适当经费补助"⟩
theorem rule_5de143724a26_42 (x : Request) :
    basis check_5de143724a26_42 x = .allowed ↔ established check_5de143724a26_42 x :=
  basis_iff check_5de143724a26_42 x
example : tests check_5de143724a26_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第七条（节选）　基层工会会员不足二十五人的，可以设立劳动法律监督员。
条件许可行为
-/
def check_48f8df0f15a1_7 : Rule := ⟨.may, some "基层工会会员不足二十五人的", none, "设立劳动法律监督员"⟩
theorem rule_48f8df0f15a1_7 (x : Request) :
    basis check_48f8df0f15a1_7 x = .allowed ↔ established check_48f8df0f15a1_7 x :=
  basis_iff check_48f8df0f15a1_7 x
example : tests check_48f8df0f15a1_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第十条（节选）　劳动者认为用人单位违反劳动法律、法规的，可以向工会或者工会劳动法律监督员举报和投诉。
条件许可行为
-/
def check_48f8df0f15a1_10 : Rule := ⟨.may, some "劳动者认为用人单位违反劳动法律、法规的", none, "向工会或者工会劳动法律监督员举报和投诉"⟩
theorem rule_48f8df0f15a1_10 (x : Request) :
    basis check_48f8df0f15a1_10 x = .allowed ↔ established check_48f8df0f15a1_10 x :=
  basis_iff check_48f8df0f15a1_10 x
example : tests check_48f8df0f15a1_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第十二条（节选）　政府有关行政部门调查处理工会移送的案件时，可以邀请工会派员参加。
条件许可行为
-/
def check_48f8df0f15a1_12 : Rule := ⟨.may, some "政府有关行政部门调查处理工会移送的案件时", none, "邀请工会派员参加"⟩
theorem rule_48f8df0f15a1_12 (x : Request) :
    basis check_48f8df0f15a1_12 x = .allowed ↔ established check_48f8df0f15a1_12 x :=
  basis_iff check_48f8df0f15a1_12 x
example : tests check_48f8df0f15a1_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第十三条（节选）　工会劳动法律监督员在向被调查单位和个人调查、取证时，有权查阅、复制与违反劳动法律、法规事实有关的资料。
条件权利行使
-/
def check_48f8df0f15a1_13 : Rule := ⟨.right, some "工会劳动法律监督员在向被调查单位和个人调查、取证时", none, "查阅、复制与违反劳动法律、法规事实有关的资料"⟩
theorem rule_48f8df0f15a1_13 (x : Request) :
    basis check_48f8df0f15a1_13 x = .entitled ↔ established check_48f8df0f15a1_13 x :=
  basis_iff check_48f8df0f15a1_13 x
example : tests check_48f8df0f15a1_13 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第二十六条（节选）　农贸市场经营管理者、场内经营者有权拒绝摊派和违法收费。
主体权利行使
-/
def check_43566d1db24d_26 : Rule := ⟨.right, none, some "农贸市场经营管理者、场内经营者", "拒绝摊派和违法收费"⟩
theorem rule_43566d1db24d_26 (x : Request) :
    basis check_43566d1db24d_26 x = .entitled ↔ established check_43566d1db24d_26 x :=
  basis_iff check_43566d1db24d_26 x
example : tests check_43566d1db24d_26 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
原文节选
第七条（节选）　市人民政府可以依法调整相关部门的职责分工。
主体许可行为
-/
def check_daf7360b461e_7 : Rule := ⟨.may, none, some "市人民政府", "依法调整相关部门的职责分工"⟩
theorem rule_daf7360b461e_7 (x : Request) :
    basis check_daf7360b461e_7 x = .allowed ↔ established check_daf7360b461e_7 x :=
  basis_iff check_daf7360b461e_7 x
example : tests check_daf7360b461e_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文节选
第十九条（节选）　单位和个人对地方国家档案馆、国家机关或者具有管理公共事务职能的组织拒绝提供利用档案有异议的，有权向同级档案主管部门申诉。
条件权利行使
-/
def check_e55ba3290d47_19 : Rule := ⟨.right, some "单位和个人对地方国家档案馆、国家机关或者具有管理公共事务职能的组织拒绝提供利用档案有异议的", none, "向同级档案主管部门申诉"⟩
theorem rule_e55ba3290d47_19 (x : Request) :
    basis check_e55ba3290d47_19 x = .entitled ↔ established check_e55ba3290d47_19 x :=
  basis_iff check_e55ba3290d47_19 x
example : tests check_e55ba3290d47_19 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第四条（节选）　残疾人和残疾人组织有权向有关部门和单位提出残疾人权益保障、残疾人事业发展等方面的意见和建议。
主体权利行使
-/
def check_77dfcd2e29d2_4 : Rule := ⟨.right, none, some "残疾人和残疾人组织", "向有关部门和单位提出残疾人权益保障、残疾人事业发展等方面的意见和建议"⟩
theorem rule_77dfcd2e29d2_4 (x : Request) :
    basis check_77dfcd2e29d2_4 x = .entitled ↔ established check_77dfcd2e29d2_4 x :=
  basis_iff check_77dfcd2e29d2_4 x
example : tests check_77dfcd2e29d2_4 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第八条（节选）　残疾人需要配备辅助器具的，可以向当地残疾人联合会提出申请。
条件许可行为
-/
def check_77dfcd2e29d2_8 : Rule := ⟨.may, some "残疾人需要配备辅助器具的", none, "向当地残疾人联合会提出申请"⟩
theorem rule_77dfcd2e29d2_8 (x : Request) :
    basis check_77dfcd2e29d2_8 x = .allowed ↔ established check_77dfcd2e29d2_8 x :=
  basis_iff check_77dfcd2e29d2_8 x
example : tests check_77dfcd2e29d2_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第二十五条（节选）　国家综合性消防救援队和政府专职消防救援队的消防车在执行火灾扑救和应急救援任务时，可以使用警报器、标志灯具；
条件许可行为
-/
def check_352ab8a51149_25 : Rule := ⟨.may, some "国家综合性消防救援队和政府专职消防救援队的消防车在执行火灾扑救和应急救援任务时", none, "使用警报器、标志灯具"⟩
theorem rule_352ab8a51149_25 (x : Request) :
    basis check_352ab8a51149_25 x = .allowed ↔ established check_352ab8a51149_25 x :=
  basis_iff check_352ab8a51149_25 x
example : tests check_352ab8a51149_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文节选
第四十二条（节选）　消防救援机构在执行灭火、应急救援任务时，可以对因占用消防车通道、消防车登高操作场地而影响消防车辆通行的障碍物实施强制让道或者拆除。
条件许可行为
-/
def check_87418de26d2b_42 : Rule := ⟨.may, some "消防救援机构在执行灭火、应急救援任务时", none, "对因占用消防车通道、消防车登高操作场地而影响消防车辆通行的障碍物实施强制让道或者拆除"⟩
theorem rule_87418de26d2b_42 (x : Request) :
    basis check_87418de26d2b_42 x = .allowed ↔ established check_87418de26d2b_42 x :=
  basis_iff check_87418de26d2b_42 x
example : tests check_87418de26d2b_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第十二条（节选）　决策机关认为风险可控的，可以作出决策；
条件许可行为
-/
def check_a94ebaa7eec6_12 : Rule := ⟨.may, some "决策机关认为风险可控的", none, "作出决策"⟩
theorem rule_a94ebaa7eec6_12 (x : Request) :
    basis check_a94ebaa7eec6_12 x = .allowed ↔ established check_a94ebaa7eec6_12 x :=
  basis_iff check_a94ebaa7eec6_12 x
example : tests check_a94ebaa7eec6_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第十四条（节选）　行政执法部门因行政执法权限、执法依据等发生争议的，本级人民政府法制工作机构可以进行协调。
条件许可行为
-/
def check_e3947e19bafc_14 : Rule := ⟨.may, some "行政执法部门因行政执法权限、执法依据等发生争议的", some "本级人民政府法制工作机构", "进行协调"⟩
theorem rule_e3947e19bafc_14 (x : Request) :
    basis check_e3947e19bafc_14 x = .allowed ↔ established check_e3947e19bafc_14 x :=
  basis_iff check_e3947e19bafc_14 x
example : tests check_e3947e19bafc_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
