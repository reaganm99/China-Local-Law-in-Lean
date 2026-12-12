import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《莆田市东圳库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1
原文节选
第三十条（节选）　乡（镇）人民政府可以结合当地实际聘任河道专管员，承担相关河道的保洁清理、信息反馈、配合执法等常规性工作。
许可条件与完整事项
-/
def check_e06f906e2bcf_30 : Rule := ⟨.may, none, some "乡（镇）人民政府", .none, "结合当地实际聘任河道专管员，承担相关河道的保洁清理、信息反馈、配合执法等常规性工作"⟩
theorem rule_e06f906e2bcf_30 (e : Evidence) :
    review check_e06f906e2bcf_30 e = .allowed ↔ established check_e06f906e2bcf_30 e :=
  established_iff check_e06f906e2bcf_30 e
example : tests check_e06f906e2bcf_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第四十四条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出法规解释要求。
许可条件与完整事项
-/
def check_2653133ec44d_44 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会以及县（区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出法规解释要求"⟩
theorem rule_2653133ec44d_44 (e : Evidence) :
    review check_2653133ec44d_44 e = .allowed ↔ established check_2653133ec44d_44 e :=
  established_iff check_2653133ec44d_44 e
example : tests check_2653133ec44d_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第六十三条（节选）　常务委员会可以根据需要，组织对相关法规开展执法检查，了解法规的执行情况，提出完善法规的意见。
许可条件与完整事项
-/
def check_2653133ec44d_63 : Rule := ⟨.may, none, some "常务委员会", .none, "根据需要，组织对相关法规开展执法检查，了解法规的执行情况，提出完善法规的意见"⟩
theorem rule_2653133ec44d_63 (e : Evidence) :
    review check_2653133ec44d_63 e = .allowed ↔ established check_2653133ec44d_63 e :=
  established_iff check_2653133ec44d_63 e
example : tests check_2653133ec44d_63 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第二十六条（节选）　市、县（区）人民政府可以根据需要统筹各方资源，建立房屋收购、产权置换、古厝租养的运营平台，促进历史建筑、传统风貌建筑的保护利用。
许可条件与完整事项
-/
def check_13d559671429_26 : Rule := ⟨.may, none, some "市、县（区）人民政府", .none, "根据需要统筹各方资源，建立房屋收购、产权置换、古厝租养的运营平台，促进历史建筑、传统风貌建筑的保护利用"⟩
theorem rule_13d559671429_26 (e : Evidence) :
    review check_13d559671429_26 e = .allowed ↔ established check_13d559671429_26 e :=
  established_iff check_13d559671429_26 e
example : tests check_13d559671429_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第四十条（节选）　市、县（区）人民政府和精神文明建设工作指导机构可以通过购买服务、褒奖等方式，支持新媒体制作和传播文明行为促进有关公益性数字文化产品。
许可条件与方式
-/
def check_cbbd90c03a4a_40 : Rule := ⟨.may, none, some "市、县（区）人民政府和精神文明建设工作指导机构", .method "通过购买服务、褒奖等方式", "支持新媒体制作和传播文明行为促进有关公益性数字文化产品"⟩
theorem rule_cbbd90c03a4a_40 (e : Evidence) :
    review check_cbbd90c03a4a_40 e = .allowed ↔ established check_cbbd90c03a4a_40 e :=
  established_iff check_cbbd90c03a4a_40 e
example : tests check_cbbd90c03a4a_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文节选
第六条（节选）　根据实际需要，可以设立村（居）级河湖林田长。
许可条件与完整事项
-/
def check_684c6c0030a3_6 : Rule := ⟨.may, some "根据实际需要", none, .none, "设立村（居）级河湖林田长"⟩
theorem rule_684c6c0030a3_6 (e : Evidence) :
    review check_684c6c0030a3_6 e = .allowed ↔ established check_684c6c0030a3_6 e :=
  established_iff check_684c6c0030a3_6 e
example : tests check_684c6c0030a3_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文节选
第十三条（节选）　根据需要，可以按照规定聘用专项河湖、林地、耕地的巡查、管护人员。
许可条件与完整事项
-/
def check_684c6c0030a3_13 : Rule := ⟨.may, some "根据需要", none, .none, "按照规定聘用专项河湖、林地、耕地的巡查、管护人员"⟩
theorem rule_684c6c0030a3_13 (e : Evidence) :
    review check_684c6c0030a3_13 e = .allowed ↔ established check_684c6c0030a3_13 e :=
  established_iff check_684c6c0030a3_13 e
example : tests check_684c6c0030a3_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
