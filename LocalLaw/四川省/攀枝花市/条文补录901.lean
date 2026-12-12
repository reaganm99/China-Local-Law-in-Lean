import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第九条（节选）　国家机关、社会团体、企业事业组织以及公民可以向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议。
主体许可行为
-/
def check_9f0735402250_9 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业组织以及公民", "向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议"⟩
theorem rule_9f0735402250_9 (x : Request) :
    basis check_9f0735402250_9 x = .allowed ↔ established check_9f0735402250_9 x :=
  basis_iff check_9f0735402250_9 x
example : tests check_9f0735402250_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第五十二条（节选）　有关专门委员会或者常务委员会工作机构可以组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_9f0735402250_52 : Rule := ⟨.may, none, some "有关专门委员会或者常务委员会工作机构", "组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估"⟩
theorem rule_9f0735402250_52 (x : Request) :
    basis check_9f0735402250_52 x = .allowed ↔ established check_9f0735402250_52 x :=
  basis_iff check_9f0735402250_52 x
example : tests check_9f0735402250_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第五十七条（节选）　有关专门委员会和常务委员会工作机构可以对报送备案的政府规章进行主动审查。
主体许可行为
-/
def check_9f0735402250_57 : Rule := ⟨.may, none, some "有关专门委员会和常务委员会工作机构", "对报送备案的政府规章进行主动审查"⟩
theorem rule_9f0735402250_57 (x : Request) :
    basis check_9f0735402250_57 x = .allowed ↔ established check_9f0735402250_57 x :=
  basis_iff check_9f0735402250_57 x
example : tests check_9f0735402250_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第五十九条（节选）　有关专门委员会、常务委员会工作机构在审查、研究中认为政府规章同宪法、法律、行政法规以及本省、市地方性法规和省人民政府规章相抵触的，可以向市人民政府提出书面审查意见、研究意见；
条件许可行为
-/
def check_9f0735402250_59 : Rule := ⟨.may, some "有关专门委员会、常务委员会工作机构在审查、研究中认为政府规章同宪法、法律、行政法规以及本省、市地方性法规和省人民政府规章相抵触的", none, "向市人民政府提出书面审查意见、研究意见"⟩
theorem rule_9f0735402250_59 (x : Request) :
    basis check_9f0735402250_59 x = .allowed ↔ established check_9f0735402250_59 x :=
  basis_iff check_9f0735402250_59 x
example : tests check_9f0735402250_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第四十条（节选）　相关行政执法部门可以依法委托符合法定条件的组织行使相关执法权。
主体许可行为
-/
def check_f6dbdcda5567_40 : Rule := ⟨.may, none, some "相关行政执法部门", "依法委托符合法定条件的组织行使相关执法权"⟩
theorem rule_f6dbdcda5567_40 (x : Request) :
    basis check_f6dbdcda5567_40 x = .allowed ↔ established check_f6dbdcda5567_40 x :=
  basis_iff check_f6dbdcda5567_40 x
example : tests check_f6dbdcda5567_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第六条（节选）　投资、捐资、认养的单位或者个人可以依法享有一定期限的绿地冠名权。
主体许可行为
-/
def check_7d6264079e64_6 : Rule := ⟨.may, none, some "投资、捐资、认养的单位或者个人", "依法享有一定期限的绿地冠名权"⟩
theorem rule_7d6264079e64_6 (x : Request) :
    basis check_7d6264079e64_6 x = .allowed ↔ established check_7d6264079e64_6 x :=
  basis_iff check_7d6264079e64_6 x
example : tests check_7d6264079e64_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第二十七条（节选）　村（居）民委员会可以建立群众扑救队伍。
主体许可行为
-/
def check_c23d817f35af_27 : Rule := ⟨.may, none, some "村（居）民委员会", "建立群众扑救队伍"⟩
theorem rule_c23d817f35af_27 (x : Request) :
    basis check_c23d817f35af_27 x = .allowed ↔ established check_c23d817f35af_27 x :=
  basis_iff check_c23d817f35af_27 x
example : tests check_c23d817f35af_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
