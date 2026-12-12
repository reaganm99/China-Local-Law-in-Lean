import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第五十四条（节选）　当事人对行政处罚决定不服的，可以依照有关法律、行政法规申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_12c9344db151_54 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依照有关法律、行政法规申请行政复议或者提起行政诉讼"⟩
theorem rule_12c9344db151_54 (x : Request) :
    basis check_12c9344db151_54 x = .allowed ↔ established check_12c9344db151_54 x :=
  basis_iff check_12c9344db151_54 x
example : tests check_12c9344db151_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第二十四条（节选）　管理专利工作的部门可以聘请技术专家组成专利保护技术咨询委员会。
主体许可行为
-/
def check_a1bbd7e17e95_24 : Rule := ⟨.may, none, some "管理专利工作的部门", "聘请技术专家组成专利保护技术咨询委员会"⟩
theorem rule_a1bbd7e17e95_24 (x : Request) :
    basis check_a1bbd7e17e95_24 x = .allowed ↔ established check_a1bbd7e17e95_24 x :=
  basis_iff check_a1bbd7e17e95_24 x
example : tests check_a1bbd7e17e95_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第二十一条（节选）　业主委员会换届的，可以聘请专业机构对业主共有收益、业主委员会工作经费等进行审计。
条件许可行为
-/
def check_f5f9713e0230_21 : Rule := ⟨.may, some "业主委员会换届的", none, "聘请专业机构对业主共有收益、业主委员会工作经费等进行审计"⟩
theorem rule_f5f9713e0230_21 (x : Request) :
    basis check_f5f9713e0230_21 x = .allowed ↔ established check_f5f9713e0230_21 x :=
  basis_iff check_f5f9713e0230_21 x
example : tests check_f5f9713e0230_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第二十八条（节选）　物业买受人认为前期物业服务合同、临时管理规约的内容侵害其合法权益的，可以向县、区人民政府物业管理行政主管部门投诉。
条件许可行为
-/
def check_f5f9713e0230_28 : Rule := ⟨.may, some "物业买受人认为前期物业服务合同、临时管理规约的内容侵害其合法权益的", none, "向县、区人民政府物业管理行政主管部门投诉"⟩
theorem rule_f5f9713e0230_28 (x : Request) :
    basis check_f5f9713e0230_28 x = .allowed ↔ established check_f5f9713e0230_28 x :=
  basis_iff check_f5f9713e0230_28 x
example : tests check_f5f9713e0230_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第三十一条（节选）　住宅小区周边道路具备夜间、特殊时期等时段性停车条件、符合安全管理和通行要求的，公安机关交通管理部门可以限定时段允许停车。
条件许可行为
-/
def check_baf0b35fe86c_31 : Rule := ⟨.may, some "住宅小区周边道路具备夜间、特殊时期等时段性停车条件、符合安全管理和通行要求的", some "公安机关交通管理部门", "限定时段允许停车"⟩
theorem rule_baf0b35fe86c_31 (x : Request) :
    basis check_baf0b35fe86c_31 x = .allowed ↔ established check_baf0b35fe86c_31 x :=
  basis_iff check_baf0b35fe86c_31 x
example : tests check_baf0b35fe86c_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第十二条（节选）　任何单位和个人有权对危害关林保护的行为进行劝阻和举报。
主体权利行使
-/
def check_d1fe0527a545_12 : Rule := ⟨.right, none, some "任何单位和个人", "对危害关林保护的行为进行劝阻和举报"⟩
theorem rule_d1fe0527a545_12 (x : Request) :
    basis check_d1fe0527a545_12 x = .entitled ↔ established check_d1fe0527a545_12 x :=
  basis_iff check_d1fe0527a545_12 x
example : tests check_d1fe0527a545_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第七条（节选）　居民委员会、村民委员会或者业主委员会可以制定文明养犬公约并组织实施。
主体许可行为
-/
def check_9b3fd1a20095_7 : Rule := ⟨.may, none, some "居民委员会、村民委员会或者业主委员会", "制定文明养犬公约并组织实施"⟩
theorem rule_9b3fd1a20095_7 (x : Request) :
    basis check_9b3fd1a20095_7 x = .allowed ↔ established check_9b3fd1a20095_7 x :=
  basis_iff check_9b3fd1a20095_7 x
example : tests check_9b3fd1a20095_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第十六条（节选）　采取防护措施后仍然无法消除危害的，可以采取移植或者搬迁住户等处理措施。
条件许可行为
-/
def check_e841f9f58b3b_16 : Rule := ⟨.may, some "采取防护措施后仍然无法消除危害的", none, "采取移植或者搬迁住户等处理措施"⟩
theorem rule_e841f9f58b3b_16 (x : Request) :
    basis check_e841f9f58b3b_16 x = .allowed ↔ established check_e841f9f58b3b_16 x :=
  basis_iff check_e841f9f58b3b_16 x
example : tests check_e841f9f58b3b_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第二十九条（节选）　任何单位和个人有权对破坏河渠及其配套设施、危害城市河渠生态环境的行为进行劝阻、制止和举报。
主体权利行使
-/
def check_cb13cb02385b_29 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏河渠及其配套设施、危害城市河渠生态环境的行为进行劝阻、制止和举报"⟩
theorem rule_cb13cb02385b_29 (x : Request) :
    basis check_cb13cb02385b_29 x = .entitled ↔ established check_cb13cb02385b_29 x :=
  basis_iff check_cb13cb02385b_29 x
example : tests check_cb13cb02385b_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文节选
第四十五条（节选）　当事人对行政处罚决定不服的，可以依照有关法律、行政法规申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_c00ed16539d1_45 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依照有关法律、行政法规申请行政复议或者提起行政诉讼"⟩
theorem rule_c00ed16539d1_45 (x : Request) :
    basis check_c00ed16539d1_45 x = .allowed ↔ established check_c00ed16539d1_45 x :=
  basis_iff check_c00ed16539d1_45 x
example : tests check_c00ed16539d1_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第二十条（节选）　市、县、区人民政府可以将民宿纳入文化和旅游消费惠民、会展节庆活动内容范围；
主体许可行为
-/
def check_b15aa76890a7_20 : Rule := ⟨.may, none, some "市、县、区人民政府", "将民宿纳入文化和旅游消费惠民、会展节庆活动内容范围"⟩
theorem rule_b15aa76890a7_20 (x : Request) :
    basis check_b15aa76890a7_20 x = .allowed ↔ established check_b15aa76890a7_20 x :=
  basis_iff check_b15aa76890a7_20 x
example : tests check_b15aa76890a7_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第七条（节选）　县（区）、乡（镇）人民政府可以采取设置湿地管护公益岗位、与村（居）民委员会共建管护、采购第三方服务等形式加强湿地基层管护。
主体许可行为
-/
def check_feaebb307d06_7 : Rule := ⟨.may, none, some "县（区）、乡（镇）人民政府", "采取设置湿地管护公益岗位、与村（居）民委员会共建管护、采购第三方服务等形式加强湿地基层管护"⟩
theorem rule_feaebb307d06_7 (x : Request) :
    basis check_feaebb307d06_7 x = .allowed ↔ established check_feaebb307d06_7 x :=
  basis_iff check_feaebb307d06_7 x
example : tests check_feaebb307d06_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第二十六条（节选）　用户对燃气计量装置准确度有异议的，可以向供气管道燃气经营企业申请测试。
条件许可行为
-/
def check_615ac503356b_26 : Rule := ⟨.may, some "用户对燃气计量装置准确度有异议的", none, "向供气管道燃气经营企业申请测试"⟩
theorem rule_615ac503356b_26 (x : Request) :
    basis check_615ac503356b_26 x = .allowed ↔ established check_615ac503356b_26 x :=
  basis_iff check_615ac503356b_26 x
example : tests check_615ac503356b_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第十四条（节选）　单位和个人可以依法设立生产力促进、技术评估、技术经纪、科技咨询、专利代理等科学技术中介服务机构。
主体许可行为
-/
def check_9bd25fc7e989_14 : Rule := ⟨.may, none, some "单位和个人", "依法设立生产力促进、技术评估、技术经纪、科技咨询、专利代理等科学技术中介服务机构"⟩
theorem rule_9bd25fc7e989_14 (x : Request) :
    basis check_9bd25fc7e989_14 x = .allowed ↔ established check_9bd25fc7e989_14 x :=
  basis_iff check_9bd25fc7e989_14 x
example : tests check_9bd25fc7e989_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
