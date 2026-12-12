import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第十条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_38e1a8e9af7a_10 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_38e1a8e9af7a_10 (e : Evidence) :
    review check_38e1a8e9af7a_10 e = .allowed ↔ established check_38e1a8e9af7a_10 e :=
  established_iff check_38e1a8e9af7a_10 e
example : tests check_38e1a8e9af7a_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第十二条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_38e1a8e9af7a_12 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_38e1a8e9af7a_12 (e : Evidence) :
    review check_38e1a8e9af7a_12 e = .allowed ↔ established check_38e1a8e9af7a_12 e :=
  established_iff check_38e1a8e9af7a_12 e
example : tests check_38e1a8e9af7a_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第五十八条（节选）　市地方性法规根据内容需要，可以分编、章、节、条、款、项、目。
许可条件与完整事项
-/
def check_38e1a8e9af7a_58 : Rule := ⟨.may, some "市地方性法规根据内容需要", none, .none, "分编、章、节、条、款、项、目"⟩
theorem rule_38e1a8e9af7a_58 (e : Evidence) :
    review check_38e1a8e9af7a_58 e = .allowed ↔ established check_38e1a8e9af7a_58 e :=
  established_iff check_38e1a8e9af7a_58 e
example : tests check_38e1a8e9af7a_58 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第六十七条（节选）　市人民政府可以根据法律、行政法规、省地方性法规和本市的地方性法规，制定政府规章。
许可条件与完整事项
-/
def check_38e1a8e9af7a_67 : Rule := ⟨.may, none, some "市人民政府", .none, "根据法律、行政法规、省地方性法规和本市的地方性法规，制定政府规章"⟩
theorem rule_38e1a8e9af7a_67 (e : Evidence) :
    review check_38e1a8e9af7a_67 e = .allowed ↔ established check_38e1a8e9af7a_67 e :=
  established_iff check_38e1a8e9af7a_67 e
example : tests check_38e1a8e9af7a_67 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第三十条（节选）　市、县（区）精神文明建设工作机构可以根据本区域文明行为促进工作的现状和目标，制定不文明行为重点治理清单和治理方案，并适时进行调整。
许可条件与完整事项
-/
def check_a28afd057b94_30 : Rule := ⟨.may, none, some "市、县（区）精神文明建设工作机构", .none, "根据本区域文明行为促进工作的现状和目标，制定不文明行为重点治理清单和治理方案，并适时进行调整"⟩
theorem rule_a28afd057b94_30 (e : Evidence) :
    review check_a28afd057b94_30 e = .allowed ↔ established check_a28afd057b94_30 e :=
  established_iff check_a28afd057b94_30 e
example : tests check_a28afd057b94_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第三十一条（节选）　承担文明行为促进工作职责的有关部门、镇人民政府、街道办事处、居民委员会、村民委员会可以招募公共文明行为引导志愿者，协助做好文明行为宣传和不文明行为劝阻、制止等工作。
许可条件与完整事项
-/
def check_a28afd057b94_31 : Rule := ⟨.may, none, some "承担文明行为促进工作职责的有关部门、镇人民政府、街道办事处、居民委员会、村民委员会", .none, "招募公共文明行为引导志愿者，协助做好文明行为宣传和不文明行为劝阻、制止等工作"⟩
theorem rule_a28afd057b94_31 (e : Evidence) :
    review check_a28afd057b94_31 e = .allowed ↔ established check_a28afd057b94_31 e :=
  established_iff check_a28afd057b94_31 e
example : tests check_a28afd057b94_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第十四条（节选）　市人民政府可以就停车位紧缺区域，在用地取得、城建费用减免、资金补助和营商环境优化等方面制定投资建设公共停车场的优惠政策。
许可条件与完整事项
-/
def check_81c89f070323_14 : Rule := ⟨.may, none, some "市人民政府", .none, "就停车位紧缺区域，在用地取得、城建费用减免、资金补助和营商环境优化等方面制定投资建设公共停车场的优惠政策"⟩
theorem rule_81c89f070323_14 (e : Evidence) :
    review check_81c89f070323_14 e = .allowed ↔ established check_81c89f070323_14 e :=
  established_iff check_81c89f070323_14 e
example : tests check_81c89f070323_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第十六条（节选）　市、县（区）人民政府可以根据车辆停放需求，组织协调利用待建土地、空闲厂区、边角空地等闲置场所设置临时停车场。
许可条件与依据
-/
def check_81c89f070323_16 : Rule := ⟨.may, none, some "市、县（区）人民政府", .basis "根据车辆停放需求", "组织协调利用待建土地、空闲厂区、边角空地等闲置场所设置临时停车场"⟩
theorem rule_81c89f070323_16 (e : Evidence) :
    review check_81c89f070323_16 e = .allowed ↔ established check_81c89f070323_16 e :=
  established_iff check_81c89f070323_16 e
example : tests check_81c89f070323_16 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第四十二条（节选）　本市人民政府与安康市人民政府可以开展联合执法活动，加强跨行政区域污染水质的违法案件查处，共同维护汉江流域正常的水生态环境秩序。
许可条件与完整事项
-/
def check_119ab8d99c60_42 : Rule := ⟨.may, none, some "本市人民政府与安康市人民政府", .none, "开展联合执法活动，加强跨行政区域污染水质的违法案件查处，共同维护汉江流域正常的水生态环境秩序"⟩
theorem rule_119ab8d99c60_42 (e : Evidence) :
    review check_119ab8d99c60_42 e = .allowed ↔ established check_119ab8d99c60_42 e :=
  established_iff check_119ab8d99c60_42 e
example : tests check_119ab8d99c60_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第十四条（节选）　市、县（区）人民政府可以根据实际需要，制定招考、招聘、引进陕南民歌优秀人才、特殊人才的政策。
许可条件与依据
-/
def check_9d6f774e93e3_14 : Rule := ⟨.may, none, some "市、县（区）人民政府", .basis "根据实际需要", "制定招考、招聘、引进陕南民歌优秀人才、特殊人才的政策"⟩
theorem rule_9d6f774e93e3_14 (e : Evidence) :
    review check_9d6f774e93e3_14 e = .allowed ↔ established check_9d6f774e93e3_14 e :=
  established_iff check_9d6f774e93e3_14 e
example : tests check_9d6f774e93e3_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
