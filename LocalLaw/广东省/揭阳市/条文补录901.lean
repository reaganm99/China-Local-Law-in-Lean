import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第三十九条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改后再向市人民代表大会常务委员会提出。
条件许可行为
-/
def check_7c8889f3aa24_39 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改后再向市人民代表大会常务委员会提出"⟩
theorem rule_7c8889f3aa24_39 (x : Request) :
    basis check_7c8889f3aa24_39 x = .allowed ↔ established check_7c8889f3aa24_39 x :=
  basis_iff check_7c8889f3aa24_39 x
example : tests check_7c8889f3aa24_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第四十五条（节选）　各方面意见比较一致的，可以经两次市人民代表大会常务委员会会议审议后交付表决。
条件许可行为
-/
def check_7c8889f3aa24_45 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次市人民代表大会常务委员会会议审议后交付表决"⟩
theorem rule_7c8889f3aa24_45 (x : Request) :
    basis check_7c8889f3aa24_45 x = .allowed ↔ established check_7c8889f3aa24_45 x :=
  basis_iff check_7c8889f3aa24_45 x
example : tests check_7c8889f3aa24_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第三十四条（节选）　逾期未修复的，可以处五百元以上二千元以下的罚款；
条件许可行为
-/
def check_08d869833df1_34 : Rule := ⟨.may, some "逾期未修复的", none, "处五百元以上二千元以下的罚款"⟩
theorem rule_08d869833df1_34 (x : Request) :
    basis check_08d869833df1_34 x = .allowed ↔ established check_08d869833df1_34 x :=
  basis_iff check_08d869833df1_34 x
example : tests check_08d869833df1_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《揭阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07
原文节选
第十四条（节选）　国家机关、企业事业单位、社会组织可以在教育培训、就业创业、享受社会服务等方面对文明行为促进先进典型给予激励。
主体许可行为
-/
def check_649e66a8f6c7_14 : Rule := ⟨.may, none, some "国家机关、企业事业单位、社会组织", "在教育培训、就业创业、享受社会服务等方面对文明行为促进先进典型给予激励"⟩
theorem rule_649e66a8f6c7_14 (x : Request) :
    basis check_649e66a8f6c7_14 x = .allowed ↔ established check_649e66a8f6c7_14 x :=
  basis_iff check_649e66a8f6c7_14 x
example : tests check_649e66a8f6c7_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第四十三条（节选）　监督检查过程中需要对生活垃圾清扫保洁效果、处理服务质量、设施运营情况等进行监管和评价的，环境卫生等主管部门可以委托具有相应资质的第三方机构进行。
条件许可行为
-/
def check_f77949ce1559_43 : Rule := ⟨.may, some "监督检查过程中需要对生活垃圾清扫保洁效果、处理服务质量、设施运营情况等进行监管和评价的", some "环境卫生等主管部门", "委托具有相应资质的第三方机构进行"⟩
theorem rule_f77949ce1559_43 (x : Request) :
    basis check_f77949ce1559_43 x = .allowed ↔ established check_f77949ce1559_43 x :=
  basis_iff check_f77949ce1559_43 x
example : tests check_f77949ce1559_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
