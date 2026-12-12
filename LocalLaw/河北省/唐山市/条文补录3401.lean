import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第二十八条（节选）　有关行政部门及其工作人员不依法履行职责或者发现违法行为不予依法查处的，对负有责任的主管人员和其他直接责任人员，依法给予行政处分；
履职行为行政处分核对
-/
def check_3a09da08384f_28 : Rule := ⟨"", "对负有责任的主管人员和其他直接责任人员，依法给予行政处分", none, some "负有责任的主管人员和其他直接责任人员", .administrative,
    "有关行政部门及其工作人员不依法履行职责或者发现违法行为不予依法查处的", []⟩
theorem rule_3a09da08384f_28 (e : Evidence) :
    review check_3a09da08384f_28 e = .matched ↔ supported check_3a09da08384f_28 e :=
  matched_iff check_3a09da08384f_28 e
example : tests check_3a09da08384f_28 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第三十七条（节选）　各级人民政府负责农村集体资产管理的工作人员滥用职权、徇私舞弊、玩忽职守的，由其所在单位或者上级主管机关给予行政处分；
履职行为行政处分核对
-/
def check_0ddfff664a6d_37 : Rule := ⟨"", "由其所在单位或者上级主管机关给予行政处分", some "其所在单位或者上级主管机关", none, .administrative,
    "各级人民政府负责农村集体资产管理的工作人员滥用职权、徇私舞弊、玩忽职守的", []⟩
theorem rule_0ddfff664a6d_37 (e : Evidence) :
    review check_0ddfff664a6d_37 e = .matched ↔ supported check_0ddfff664a6d_37 e :=
  matched_iff check_0ddfff664a6d_37 e
example : tests check_0ddfff664a6d_37 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第五十八条（节选）　房地产交易管理相关部门及其工作人员有徇私舞弊、玩忽职守、滥用职权、索贿受贿等违法违纪行为的，依法给予行政处分；
履职行为行政处分核对
-/
def check_988c0010ec3c_58 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "房地产交易管理相关部门及其工作人员有徇私舞弊、玩忽职守、滥用职权、索贿受贿等违法违纪行为的", []⟩
theorem rule_988c0010ec3c_58 (e : Evidence) :
    review check_988c0010ec3c_58 e = .matched ↔ supported check_988c0010ec3c_58 e :=
  matched_iff check_988c0010ec3c_58 e
example : tests check_988c0010ec3c_58 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第四十五条（节选）　港口设施所在地县级人民政府、市海洋口岸和港航行政管理部门或者其他有关部门、机构及其工作人员在港口管理过程中有下列行为之一的，对直接负责的主管人员或者其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任:（一）违反规定的权限、程序批准或者修改港口总体规划的；（二）不按照规定的条件、程序和期限实施行政许可的；（三）不依法履行安全生产监督管理职责，造成生产安全事故的；（四）参与或者变相参与港口经营的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为行政处分核对
-/
def check_931d96bd138a_45 : Rule := ⟨"港口设施所在地县级人民政府、市海洋口岸和港航行政管理部门或者其他有关部门、机构及其工作人员在港口管理过程中", "对直接负责的主管人员或者其他直接责任人员依法给予行政处分", none, some "直接负责的主管人员或者其他直接责任人员", .administrative,
    "违反规定的权限、程序批准或者修改港口总体规划的", ["不按照规定的条件、程序和期限实施行政许可的", "不依法履行安全生产监督管理职责，造成生产安全事故的", "参与或者变相参与港口经营的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_931d96bd138a_45 (e : Evidence) :
    review check_931d96bd138a_45 e = .matched ↔ supported check_931d96bd138a_45 e :=
  matched_iff check_931d96bd138a_45 e
example : tests check_931d96bd138a_45 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文节选
第三十六条（节选）　卫生行政执法人员或者其他工作人员在献血、用血的监督管理工作中玩忽职守、滥用职权、徇私舞弊，给公民人身造成损害的，由其所在单位或者上级主管部门给予行政处分；
履职行为行政处分核对
-/
def check_effd397e1e1c_36 : Rule := ⟨"", "由其所在单位或者上级主管部门给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "卫生行政执法人员或者其他工作人员在献血、用血的监督管理工作中玩忽职守、滥用职权、徇私舞弊，给公民人身造成损害的", []⟩
theorem rule_effd397e1e1c_36 (e : Evidence) :
    review check_effd397e1e1c_36 e = .matched ↔ supported check_effd397e1e1c_36 e :=
  matched_iff check_effd397e1e1c_36 e
example : tests check_effd397e1e1c_36 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《清东陵保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024eff1a130c
原文节选
第十八条（节选）　各级人民政府和有关部门及其工作人员有下列行为之一的，对负有责任的领导人员和直接责任人员依规依纪依法给予处分；构成犯罪的，依法追究刑事责任：（一）不按照规定条件和程序办理审批事项的；（二）造成清东陵陵区布局、环境、历史风貌等严重破坏的；（三）造成文物损毁或者流失的；（四）对执行职务中发现的问题或者接到的举报，不依法处理或者相互推诿的；（五）贪污、挪用专项资金的；（六）玩忽职守、滥用职权、徇私舞弊等其他行为。
列举行为处分核对
-/
def check_6b15441ca0f6_18 : Rule := ⟨"各级人民政府和有关部门及其工作人员", "对负有责任的领导人员和直接责任人员依规依纪依法给予处分", none, some "负有责任的领导人员和直接责任人员依规依纪", .discipline,
    "不按照规定条件和程序办理审批事项的", ["造成清东陵陵区布局、环境、历史风貌等严重破坏的", "造成文物损毁或者流失的", "对执行职务中发现的问题或者接到的举报，不依法处理或者相互推诿的", "贪污、挪用专项资金的", "玩忽职守、滥用职权、徇私舞弊等其他行为"]⟩
theorem rule_6b15441ca0f6_18 (e : Evidence) :
    review check_6b15441ca0f6_18 e = .matched ↔ supported check_6b15441ca0f6_18 e :=
  matched_iff check_6b15441ca0f6_18 e
example : tests check_6b15441ca0f6_18 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
