import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文节选
第十一条（节选）　不具备条件的，可以按照有关规定就近就地利用或者依法妥善处理。
条件许可行为
-/
def check_89e75b2d1ba3_11 : Rule := ⟨.may, some "不具备条件的", none, "按照有关规定就近就地利用或者依法妥善处理"⟩
theorem rule_89e75b2d1ba3_11 (x : Request) :
    basis check_89e75b2d1ba3_11 x = .allowed ↔ established check_89e75b2d1ba3_11 x :=
  basis_iff check_89e75b2d1ba3_11 x
example : tests check_89e75b2d1ba3_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第十四条（节选）　主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_3315e9bdf69c_14 : Rule := ⟨.may, some "主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_3315e9bdf69c_14 (x : Request) :
    basis check_3315e9bdf69c_14 x = .allowed ↔ established check_3315e9bdf69c_14 x :=
  basis_iff check_3315e9bdf69c_14 x
example : tests check_3315e9bdf69c_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文节选
第四条（节选）　任何单位和个人有权对损害水源地保护的行为进行劝阻和举报。
主体权利行使
-/
def check_5058bfab234b_4 : Rule := ⟨.right, none, some "任何单位和个人", "对损害水源地保护的行为进行劝阻和举报"⟩
theorem rule_5058bfab234b_4 (x : Request) :
    basis check_5058bfab234b_4 x = .entitled ↔ established check_5058bfab234b_4 x :=
  basis_iff check_5058bfab234b_4 x
example : tests check_5058bfab234b_4 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文节选
第十八条（节选）　公民有权对不文明行为进行劝阻、制止并向有关部门举报；
主体权利行使
-/
def check_46b432d5a4a8_18 : Rule := ⟨.right, none, some "公民", "对不文明行为进行劝阻、制止并向有关部门举报"⟩
theorem rule_46b432d5a4a8_18 (x : Request) :
    basis check_46b432d5a4a8_18 x = .entitled ↔ established check_46b432d5a4a8_18 x :=
  basis_iff check_46b432d5a4a8_18 x
example : tests check_46b432d5a4a8_18 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四平市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595
原文节选
第十四条（节选）　经水行政主管部门依法许可后，可以在河道管理范围内从事采砂活动。
条件许可行为
-/
def check_88d1553d1381_14 : Rule := ⟨.may, some "经水行政主管部门依法许可后", none, "在河道管理范围内从事采砂活动"⟩
theorem rule_88d1553d1381_14 (x : Request) :
    basis check_88d1553d1381_14 x = .allowed ↔ established check_88d1553d1381_14 x :=
  basis_iff check_88d1553d1381_14 x
example : tests check_88d1553d1381_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第五条（节选）　国家机关、社会团体、企事业单位和其他组织可以设立专门组织或者确定专人负责开展爱国卫生运动。
主体许可行为
-/
def check_c2289e226f3f_5 : Rule := ⟨.may, none, some "国家机关、社会团体、企事业单位和其他组织", "设立专门组织或者确定专人负责开展爱国卫生运动"⟩
theorem rule_c2289e226f3f_5 (x : Request) :
    basis check_c2289e226f3f_5 x = .allowed ↔ established check_c2289e226f3f_5 x :=
  basis_iff check_c2289e226f3f_5 x
example : tests check_c2289e226f3f_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
原文节选
第八条（节选）　人民法院可以会同相关部门建立健全诉讼案件特邀调解工作机制。
主体许可行为
-/
def check_61c55e089472_8 : Rule := ⟨.may, none, some "人民法院", "会同相关部门建立健全诉讼案件特邀调解工作机制"⟩
theorem rule_61c55e089472_8 (x : Request) :
    basis check_61c55e089472_8 x = .allowed ↔ established check_61c55e089472_8 x :=
  basis_iff check_61c55e089472_8 x
example : tests check_61c55e089472_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《四平市黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354
原文节选
第九条（节选）　检察机关和符合条件的社会组织可以依照有关法律规定对破坏黑土地资源环境、损害社会公共利益的行为提起公益诉讼。
主体许可行为
-/
def check_fb7463be5e37_9 : Rule := ⟨.may, none, some "检察机关和符合条件的社会组织", "依照有关法律规定对破坏黑土地资源环境、损害社会公共利益的行为提起公益诉讼"⟩
theorem rule_fb7463be5e37_9 (x : Request) :
    basis check_fb7463be5e37_9 x = .allowed ↔ established check_fb7463be5e37_9 x :=
  basis_iff check_fb7463be5e37_9 x
example : tests check_fb7463be5e37_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
