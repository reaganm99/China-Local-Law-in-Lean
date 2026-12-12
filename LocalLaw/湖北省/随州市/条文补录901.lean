import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第七条（节选）　国家机关、政党、团体、组织以及公民可以向常务委员会提出制定地方性法规的建议和意见。
主体许可行为
-/
def check_fa2edce6597d_7 : Rule := ⟨.may, none, some "国家机关、政党、团体、组织以及公民", "向常务委员会提出制定地方性法规的建议和意见"⟩
theorem rule_fa2edce6597d_7 (x : Request) :
    basis check_fa2edce6597d_7 x = .allowed ↔ established check_fa2edce6597d_7 x :=
  basis_iff check_fa2edce6597d_7 x
example : tests check_fa2edce6597d_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第三十条（节选）　法规案中有关问题专业性较强的，专门委员会可以组织有关方面专家、学者或者专业工作者进行论证。
条件许可行为
-/
def check_fa2edce6597d_30 : Rule := ⟨.may, some "法规案中有关问题专业性较强的", some "专门委员会", "组织有关方面专家、学者或者专业工作者进行论证"⟩
theorem rule_fa2edce6597d_30 (x : Request) :
    basis check_fa2edce6597d_30 x = .allowed ↔ established check_fa2edce6597d_30 x :=
  basis_iff check_fa2edce6597d_30 x
example : tests check_fa2edce6597d_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第四十一条（节选）　市人民政府、市中级人民法院、市人民检察院、专门委员会以及下级人民代表大会常务委员会可以向常务委员会提出法规解释要求。
主体许可行为
-/
def check_fa2edce6597d_41 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院、专门委员会以及下级人民代表大会常务委员会", "向常务委员会提出法规解释要求"⟩
theorem rule_fa2edce6597d_41 (x : Request) :
    basis check_fa2edce6597d_41 x = .allowed ↔ established check_fa2edce6597d_41 x :=
  basis_iff check_fa2edce6597d_41 x
example : tests check_fa2edce6597d_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第二十一条（节选）　街道办事处、乡镇人民政府可以根据需要委托第三方审计机构对业主大会和业主委员会财务情况进行审计。
主体许可行为
-/
def check_9f9e3262f5df_21 : Rule := ⟨.may, none, some "街道办事处、乡镇人民政府", "根据需要委托第三方审计机构对业主大会和业主委员会财务情况进行审计"⟩
theorem rule_9f9e3262f5df_21 (x : Request) :
    basis check_9f9e3262f5df_21 x = .allowed ↔ established check_9f9e3262f5df_21 x :=
  basis_iff check_9f9e3262f5df_21 x
example : tests check_9f9e3262f5df_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第三十三条（节选）　业主逾期不支付物业费的，物业服务人可以催告其在合理期限内支付；
条件许可行为
-/
def check_9f9e3262f5df_33 : Rule := ⟨.may, some "业主逾期不支付物业费的", some "物业服务人", "催告其在合理期限内支付"⟩
theorem rule_9f9e3262f5df_33 (x : Request) :
    basis check_9f9e3262f5df_33 x = .allowed ↔ established check_9f9e3262f5df_33 x :=
  basis_iff check_9f9e3262f5df_33 x
example : tests check_9f9e3262f5df_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《随州市城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032aef0942885
原文节选
第七条（节选）　对举报属实的，可以给予适当奖励。
条件许可行为
-/
def check_3f37228aeffc_7 : Rule := ⟨.may, some "对举报属实的", none, "给予适当奖励"⟩
theorem rule_3f37228aeffc_7 (x : Request) :
    basis check_3f37228aeffc_7 x = .allowed ↔ established check_3f37228aeffc_7 x :=
  basis_iff check_3f37228aeffc_7 x
example : tests check_3f37228aeffc_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第四十一条（节选）　拒不改正或者多次违反的，有关行政执法部门可以在法律法规规定的处罚幅度范围内从重处罚。
条件许可行为
-/
def check_33408a3b4faf_41 : Rule := ⟨.may, some "拒不改正或者多次违反的", some "有关行政执法部门", "在法律法规规定的处罚幅度范围内从重处罚"⟩
theorem rule_33408a3b4faf_41 (x : Request) :
    basis check_33408a3b4faf_41 x = .allowed ↔ established check_33408a3b4faf_41 x :=
  basis_iff check_33408a3b4faf_41 x
example : tests check_33408a3b4faf_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《随州市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f
原文节选
第十八条（节选）　其他法律规定的机关和有关组织向人民法院提起公益诉讼的，检察机关和市、县（市、区）人民政府自然资源和城乡建设等部门可以依法予以支持。
条件许可行为
-/
def check_36ecfb962fd3_18 : Rule := ⟨.may, some "其他法律规定的机关和有关组织向人民法院提起公益诉讼的", some "检察机关和市、县（市、区）人民政府自然资源和城乡建设等部门", "依法予以支持"⟩
theorem rule_36ecfb962fd3_18 (x : Request) :
    basis check_36ecfb962fd3_18 x = .allowed ↔ established check_36ecfb962fd3_18 x :=
  basis_iff check_36ecfb962fd3_18 x
example : tests check_36ecfb962fd3_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
