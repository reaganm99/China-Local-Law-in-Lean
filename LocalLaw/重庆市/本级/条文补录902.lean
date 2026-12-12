import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第四十五条（节选）　劳动争议仲裁机构不予受理或者对仲裁裁决不服的，可以就该劳动争议事项向人民法院提起诉讼。
条件许可行为
-/
def check_a8a6f7291199_45 : Rule := ⟨.may, some "劳动争议仲裁机构不予受理或者对仲裁裁决不服的", none, "就该劳动争议事项向人民法院提起诉讼"⟩
theorem rule_a8a6f7291199_45 (x : Request) :
    basis check_a8a6f7291199_45 x = .allowed ↔ established check_a8a6f7291199_45 x :=
  basis_iff check_a8a6f7291199_45 x
example : tests check_a8a6f7291199_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第二十四条（节选）　协调确有困难的，可以向上一级人民政府申请协调。
条件许可行为
-/
def check_7204e72cd1df_24 : Rule := ⟨.may, some "协调确有困难的", none, "向上一级人民政府申请协调"⟩
theorem rule_7204e72cd1df_24 (x : Request) :
    basis check_7204e72cd1df_24 x = .allowed ↔ established check_7204e72cd1df_24 x :=
  basis_iff check_7204e72cd1df_24 x
example : tests check_7204e72cd1df_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第二十六条（节选）　不能及时消除污染影响的，海事管理机构或者交通运输主管部门可以采取清除、打捞、拖航、引航、过驳等必要措施。
条件许可行为
-/
def check_f2ca92bce3e8_26 : Rule := ⟨.may, some "不能及时消除污染影响的", some "海事管理机构或者交通运输主管部门", "采取清除、打捞、拖航、引航、过驳等必要措施"⟩
theorem rule_f2ca92bce3e8_26 (x : Request) :
    basis check_f2ca92bce3e8_26 x = .allowed ↔ established check_f2ca92bce3e8_26 x :=
  basis_iff check_f2ca92bce3e8_26 x
example : tests check_f2ca92bce3e8_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第三十条（节选）　疾病预防控制部门可以会同民政部门在婚姻登记场所设立艾滋病免费自愿咨询检测点。
主体许可行为
-/
def check_bf2be12d91e4_30 : Rule := ⟨.may, none, some "疾病预防控制部门", "会同民政部门在婚姻登记场所设立艾滋病免费自愿咨询检测点"⟩
theorem rule_bf2be12d91e4_30 (x : Request) :
    basis check_bf2be12d91e4_30 x = .allowed ↔ established check_bf2be12d91e4_30 x :=
  basis_iff check_bf2be12d91e4_30 x
example : tests check_bf2be12d91e4_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第十三条（节选）　行政执法监督机构可以根据公民、法人和其他组织的申诉、控告、检举和新闻媒体反映的事项适时组织专项行政执法监督检查。
主体许可行为
-/
def check_aef139b56dc8_13 : Rule := ⟨.may, none, some "行政执法监督机构", "根据公民、法人和其他组织的申诉、控告、检举和新闻媒体反映的事项适时组织专项行政执法监督检查"⟩
theorem rule_aef139b56dc8_13 (x : Request) :
    basis check_aef139b56dc8_13 x = .allowed ↔ established check_aef139b56dc8_13 x :=
  basis_iff check_aef139b56dc8_13 x
example : tests check_aef139b56dc8_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第九条（节选）　公安机关可以主动认定见义勇为人员。
主体许可行为
-/
def check_96d0ed89e8f3_9 : Rule := ⟨.may, none, some "公安机关", "主动认定见义勇为人员"⟩
theorem rule_96d0ed89e8f3_9 (x : Request) :
    basis check_96d0ed89e8f3_9 x = .allowed ↔ established check_96d0ed89e8f3_9 x :=
  basis_iff check_96d0ed89e8f3_9 x
example : tests check_96d0ed89e8f3_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第十九条（节选）　见义勇为人员或者其子女符合征兵条件的，可以优先推荐应征入伍。
条件许可行为
-/
def check_96d0ed89e8f3_19 : Rule := ⟨.may, some "见义勇为人员或者其子女符合征兵条件的", none, "优先推荐应征入伍"⟩
theorem rule_96d0ed89e8f3_19 (x : Request) :
    basis check_96d0ed89e8f3_19 x = .allowed ↔ established check_96d0ed89e8f3_19 x :=
  basis_iff check_96d0ed89e8f3_19 x
example : tests check_96d0ed89e8f3_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第二十条（节选）　企业、事业单位需要对其计量检测体系进行评定的，可以向市质量技术监督行政管理部门申请计量合格确认。
条件许可行为
-/
def check_450c84cac489_20 : Rule := ⟨.may, some "企业、事业单位需要对其计量检测体系进行评定的", none, "向市质量技术监督行政管理部门申请计量合格确认"⟩
theorem rule_450c84cac489_20 (x : Request) :
    basis check_450c84cac489_20 x = .allowed ↔ established check_450c84cac489_20 x :=
  basis_iff check_450c84cac489_20 x
example : tests check_450c84cac489_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第四十一条（节选）　运营单位有权查验乘客的乘车凭证。
主体权利行使
-/
def check_ffbbccced29c_41 : Rule := ⟨.right, none, some "运营单位", "查验乘客的乘车凭证"⟩
theorem rule_ffbbccced29c_41 (x : Request) :
    basis check_ffbbccced29c_41 x = .entitled ↔ established check_ffbbccced29c_41 x :=
  basis_iff check_ffbbccced29c_41 x
example : tests check_ffbbccced29c_41 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第五十八条（节选）　公安机关交通管理部门可以定期向社会公布学校、幼儿园交通事故发生情况。
主体许可行为
-/
def check_01e10a361e8c_58 : Rule := ⟨.may, none, some "公安机关交通管理部门", "定期向社会公布学校、幼儿园交通事故发生情况"⟩
theorem rule_01e10a361e8c_58 (x : Request) :
    basis check_01e10a361e8c_58 x = .allowed ↔ established check_01e10a361e8c_58 x :=
  basis_iff check_01e10a361e8c_58 x
example : tests check_01e10a361e8c_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第三十三条（节选）　协商不成的，可以向交通主管部门申请行政裁决。
条件许可行为
-/
def check_054a00526d21_33 : Rule := ⟨.may, some "协商不成的", none, "向交通主管部门申请行政裁决"⟩
theorem rule_054a00526d21_33 (x : Request) :
    basis check_054a00526d21_33 x = .allowed ↔ established check_054a00526d21_33 x :=
  basis_iff check_054a00526d21_33 x
example : tests check_054a00526d21_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第六十九条（节选）　逾期不到指定机构接受调查处理的，交通运输综合行政执法机构可以依法作出处理决定；
条件许可行为
-/
def check_054a00526d21_69 : Rule := ⟨.may, some "逾期不到指定机构接受调查处理的", some "交通运输综合行政执法机构", "依法作出处理决定"⟩
theorem rule_054a00526d21_69 (x : Request) :
    basis check_054a00526d21_69 x = .allowed ↔ established check_054a00526d21_69 x :=
  basis_iff check_054a00526d21_69 x
example : tests check_054a00526d21_69 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第四十二条（节选）　任何组织或者个人有权向市、区县（自治县）卫生健康部门或者相关部门举报遗体和人体器官捐献过程中的违法犯罪行为；
主体权利行使
-/
def check_68808a260b78_42 : Rule := ⟨.right, none, some "任何组织或者个人", "向市、区县（自治县）卫生健康部门或者相关部门举报遗体和人体器官捐献过程中的违法犯罪行为"⟩
theorem rule_68808a260b78_42 (x : Request) :
    basis check_68808a260b78_42 x = .entitled ↔ established check_68808a260b78_42 x :=
  basis_iff check_68808a260b78_42 x
example : tests check_68808a260b78_42 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第十一条（节选）　对不具备划定自然保护地条件的，市、区县（自治县）人民政府可以采取划定禁猎（渔）区、规定禁猎（渔）期等措施予以保护。
条件许可行为
-/
def check_697194218e5e_11 : Rule := ⟨.may, some "对不具备划定自然保护地条件的", some "市、区县（自治县）人民政府", "采取划定禁猎（渔）区、规定禁猎（渔）期等措施予以保护"⟩
theorem rule_697194218e5e_11 (x : Request) :
    basis check_697194218e5e_11 x = .allowed ↔ established check_697194218e5e_11 x :=
  basis_iff check_697194218e5e_11 x
example : tests check_697194218e5e_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第二十四条（节选）　对铁路运输企业的决定有异议的，可以申请铁路安全监管部门等依法协调处理。
条件许可行为
-/
def check_a86ce9b2de09_24 : Rule := ⟨.may, some "对铁路运输企业的决定有异议的", none, "申请铁路安全监管部门等依法协调处理"⟩
theorem rule_a86ce9b2de09_24 (x : Request) :
    basis check_a86ce9b2de09_24 x = .allowed ↔ established check_a86ce9b2de09_24 x :=
  basis_iff check_a86ce9b2de09_24 x
example : tests check_a86ce9b2de09_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第二十六条（节选）　情况紧急的，铁路运输企业可以先行采取相关措施。
条件许可行为
-/
def check_a86ce9b2de09_26 : Rule := ⟨.may, some "情况紧急的", some "铁路运输企业", "先行采取相关措施"⟩
theorem rule_a86ce9b2de09_26 (x : Request) :
    basis check_a86ce9b2de09_26 x = .allowed ↔ established check_a86ce9b2de09_26 x :=
  basis_iff check_a86ce9b2de09_26 x
example : tests check_a86ce9b2de09_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第三十条（节选）　情况特别紧急时，有关人民政府可以对经劝导仍拒绝转移的群众实施强制转移。
条件许可行为
-/
def check_fc6ab9ce9327_30 : Rule := ⟨.may, some "情况特别紧急时", some "有关人民政府", "对经劝导仍拒绝转移的群众实施强制转移"⟩
theorem rule_fc6ab9ce9327_30 (x : Request) :
    basis check_fc6ab9ce9327_30 x = .allowed ↔ established check_fc6ab9ce9327_30 x :=
  basis_iff check_fc6ab9ce9327_30 x
example : tests check_fc6ab9ce9327_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第五十六条（节选）　当事人认为具体行政行为侵犯其合法权益的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_fc6ab9ce9327_56 : Rule := ⟨.may, some "当事人认为具体行政行为侵犯其合法权益的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_fc6ab9ce9327_56 (x : Request) :
    basis check_fc6ab9ce9327_56 x = .allowed ↔ established check_fc6ab9ce9327_56 x :=
  basis_iff check_fc6ab9ce9327_56 x
example : tests check_fc6ab9ce9327_56 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第十二条（节选）　为青年提供免费创业培训的，可以按照规定申请领取创业培训补贴。
条件许可行为
-/
def check_ea51b41c1ea1_12 : Rule := ⟨.may, some "为青年提供免费创业培训的", none, "按照规定申请领取创业培训补贴"⟩
theorem rule_ea51b41c1ea1_12 (x : Request) :
    basis check_ea51b41c1ea1_12 x = .allowed ↔ established check_ea51b41c1ea1_12 x :=
  basis_iff check_ea51b41c1ea1_12 x
example : tests check_ea51b41c1ea1_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市青年创业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9acb5e92831
原文节选
第二十六条（节选）　创业青年及其相关企业已纠正失信行为、消除不良影响、符合信用修复条件的，可以提出信用修复申请。
条件许可行为
-/
def check_ea51b41c1ea1_26 : Rule := ⟨.may, some "创业青年及其相关企业已纠正失信行为、消除不良影响、符合信用修复条件的", none, "提出信用修复申请"⟩
theorem rule_ea51b41c1ea1_26 (x : Request) :
    basis check_ea51b41c1ea1_26 x = .allowed ↔ established check_ea51b41c1ea1_26 x :=
  basis_iff check_ea51b41c1ea1_26 x
example : tests check_ea51b41c1ea1_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第五条（节选）　市、区县（自治县）人大财经委、人大常委会预算工委在开展预算审查监督工作时，可以聘请专家提供咨询和技术服务。
条件许可行为
-/
def check_cba3fcc5f6a4_5 : Rule := ⟨.may, some "市、区县（自治县）人大财经委、人大常委会预算工委在开展预算审查监督工作时", none, "聘请专家提供咨询和技术服务"⟩
theorem rule_cba3fcc5f6a4_5 (x : Request) :
    basis check_cba3fcc5f6a4_5 x = .allowed ↔ established check_cba3fcc5f6a4_5 x :=
  basis_iff check_cba3fcc5f6a4_5 x
example : tests check_cba3fcc5f6a4_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第三十三条（节选）　公安机关在对未成年人进行矫治教育时，可以根据需要邀请学校、村（居）民委员会以及社会工作服务机构等社会组织参与。
条件许可行为
-/
def check_da9d7d22325c_33 : Rule := ⟨.may, some "公安机关在对未成年人进行矫治教育时", none, "根据需要邀请学校、村（居）民委员会以及社会工作服务机构等社会组织参与"⟩
theorem rule_da9d7d22325c_33 (x : Request) :
    basis check_da9d7d22325c_33 x = .allowed ↔ established check_da9d7d22325c_33 x :=
  basis_iff check_da9d7d22325c_33 x
example : tests check_da9d7d22325c_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第九条（节选）　具有区域代表性的，可以申请设立市级风景名胜区。
条件许可行为
-/
def check_582f013a7e63_9 : Rule := ⟨.may, some "具有区域代表性的", none, "申请设立市级风景名胜区"⟩
theorem rule_582f013a7e63_9 (x : Request) :
    basis check_582f013a7e63_9 x = .allowed ↔ established check_582f013a7e63_9 x :=
  basis_iff check_582f013a7e63_9 x
example : tests check_582f013a7e63_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第三十五条（节选）　涉及风景名胜区内资源、文物的保护、利用和管理的，有关部门可以将部分管理职能和行政处罚职能委托风景名胜区管理机构实施。
条件许可行为
-/
def check_582f013a7e63_35 : Rule := ⟨.may, some "涉及风景名胜区内资源、文物的保护、利用和管理的", some "有关部门", "将部分管理职能和行政处罚职能委托风景名胜区管理机构实施"⟩
theorem rule_582f013a7e63_35 (x : Request) :
    basis check_582f013a7e63_35 x = .allowed ↔ established check_582f013a7e63_35 x :=
  basis_iff check_582f013a7e63_35 x
example : tests check_582f013a7e63_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第三十八条（节选）　食品小作坊生产加工的食品没有食品安全国家标准和地方标准的，区县（自治县）人民政府可以根据实际需要组织卫生行政、食品药品监督管理等部门制定食品质量规范。
条件许可行为
-/
def check_979be1d2888f_38 : Rule := ⟨.may, some "食品小作坊生产加工的食品没有食品安全国家标准和地方标准的", some "区县（自治县）人民政府", "根据实际需要组织卫生行政、食品药品监督管理等部门制定食品质量规范"⟩
theorem rule_979be1d2888f_38 (x : Request) :
    basis check_979be1d2888f_38 x = .allowed ↔ established check_979be1d2888f_38 x :=
  basis_iff check_979be1d2888f_38 x
example : tests check_979be1d2888f_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
