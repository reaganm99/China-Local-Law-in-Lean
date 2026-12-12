import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第二十六条（节选）　如有一个及以上申办人主动提出采取招拍挂方式供给土地的，可以按招拍挂方式供地。
条件许可行为
-/
def check_cd641ea89486_26 : Rule := ⟨.may, some "如有一个及以上申办人主动提出采取招拍挂方式供给土地的", none, "按招拍挂方式供地"⟩
theorem rule_cd641ea89486_26 (x : Request) :
    basis check_cd641ea89486_26 x = .allowed ↔ established check_cd641ea89486_26 x :=
  basis_iff check_cd641ea89486_26 x
example : tests check_cd641ea89486_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第九条（节选）　国家机关、社会团体、企业事业组织以及公民可以提出立法建议。
主体许可行为
-/
def check_2653133ec44d_9 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业组织以及公民", "提出立法建议"⟩
theorem rule_2653133ec44d_9 (x : Request) :
    basis check_2653133ec44d_9 x = .allowed ↔ established check_2653133ec44d_9 x :=
  basis_iff check_2653133ec44d_9 x
example : tests check_2653133ec44d_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第二十八条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_2653133ec44d_28 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_2653133ec44d_28 (x : Request) :
    basis check_2653133ec44d_28 x = .allowed ↔ established check_2653133ec44d_28 x :=
  basis_iff check_2653133ec44d_28 x
example : tests check_2653133ec44d_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第五十二条（节选）　市监察委员会、市中级人民法院、市人民检察院、县（区）人民代表大会常务委员会认为市人民政府规章同宪法、法律、行政法规和省级、本市地方性法规相抵触或者存在合法性问题的，可以向常务委员会书面提出进行审查的要求。
条件许可行为
-/
def check_2653133ec44d_52 : Rule := ⟨.may, some "市监察委员会、市中级人民法院、市人民检察院、县（区）人民代表大会常务委员会认为市人民政府规章同宪法、法律、行政法规和省级、本市地方性法规相抵触或者存在合法性问题的", none, "向常务委员会书面提出进行审查的要求"⟩
theorem rule_2653133ec44d_52 (x : Request) :
    basis check_2653133ec44d_52 x = .allowed ↔ established check_2653133ec44d_52 x :=
  basis_iff check_2653133ec44d_52 x
example : tests check_2653133ec44d_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第五十三条（节选）　法制委员会审查认为市人民政府规章同宪法、法律、行政法规和省级、本市地方性法规相抵触或者存在合法性问题的，可以向市人民政府提出书面审查意见。
条件许可行为
-/
def check_2653133ec44d_53 : Rule := ⟨.may, some "法制委员会审查认为市人民政府规章同宪法、法律、行政法规和省级、本市地方性法规相抵触或者存在合法性问题的", none, "向市人民政府提出书面审查意见"⟩
theorem rule_2653133ec44d_53 (x : Request) :
    basis check_2653133ec44d_53 x = .allowed ↔ established check_2653133ec44d_53 x :=
  basis_iff check_2653133ec44d_53 x
example : tests check_2653133ec44d_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第十四条（节选）　财政、文化和旅游主管部门可以予以适当的经费补贴和政策扶持。
主体许可行为
-/
def check_cbbd90c03a4a_14 : Rule := ⟨.may, none, some "财政、文化和旅游主管部门", "予以适当的经费补贴和政策扶持"⟩
theorem rule_cbbd90c03a4a_14 (x : Request) :
    basis check_cbbd90c03a4a_14 x = .allowed ↔ established check_cbbd90c03a4a_14 x :=
  basis_iff check_cbbd90c03a4a_14 x
example : tests check_cbbd90c03a4a_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第二十八条（节选）　行政执法人员在查处列入重点治理清单的不文明行为时，可以依法要求行为人提供姓名、住址、联系方式等基本信息。
条件许可行为
-/
def check_cbbd90c03a4a_28 : Rule := ⟨.may, some "行政执法人员在查处列入重点治理清单的不文明行为时", none, "依法要求行为人提供姓名、住址、联系方式等基本信息"⟩
theorem rule_cbbd90c03a4a_28 (x : Request) :
    basis check_cbbd90c03a4a_28 x = .allowed ↔ established check_cbbd90c03a4a_28 x :=
  basis_iff check_cbbd90c03a4a_28 x
example : tests check_cbbd90c03a4a_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第三十八条（节选）　在公共场所实施不文明行为的，管理单位有权劝阻、制止；
条件权利行使
-/
def check_cbbd90c03a4a_38 : Rule := ⟨.right, some "在公共场所实施不文明行为的", some "管理单位", "劝阻、制止"⟩
theorem rule_cbbd90c03a4a_38 (x : Request) :
    basis check_cbbd90c03a4a_38 x = .entitled ↔ established check_cbbd90c03a4a_38 x :=
  basis_iff check_cbbd90c03a4a_38 x
example : tests check_cbbd90c03a4a_38 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
