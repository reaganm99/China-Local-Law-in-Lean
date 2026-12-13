import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第九条（节选）　管理中心与其分支机构应当实行统一的规章制度，
制度运行与推行核对
-/
def check_1d3b17c1168b_9 : Rule :=
  ⟨"管理中心与其分支机构", .duty, "", .operate, none, "统一的规章制度"⟩
theorem rule_1d3b17c1168b_9 (e : Evidence) :
    review check_1d3b17c1168b_9 e = .matched ↔ confirmed check_1d3b17c1168b_9 e :=
  matched_iff check_1d3b17c1168b_9 e
example : tests check_1d3b17c1168b_9 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第七条（节选）　城市市容环境卫生工作实行责任区制度。
制度运行与推行核对
-/
def check_010ccf4d1ae8_7 : Rule :=
  ⟨"城市市容环境卫生工作", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_010ccf4d1ae8_7 (e : Evidence) :
    review check_010ccf4d1ae8_7 e = .matched ↔ confirmed check_010ccf4d1ae8_7 e :=
  matched_iff check_010ccf4d1ae8_7 e
example : tests check_010ccf4d1ae8_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第十九条（节选）　市、区县（市）人民政府和有关部门应当实行社会风险防控责任制，
制度运行与推行核对
-/
def check_0031ec4127a1_19 : Rule :=
  ⟨"市、区县（市）人民政府和有关部门", .duty, "", .operate, none, "社会风险防控责任制"⟩
theorem rule_0031ec4127a1_19 (e : Evidence) :
    review check_0031ec4127a1_19 e = .matched ↔ confirmed check_0031ec4127a1_19 e :=
  matched_iff check_0031ec4127a1_19 e
example : tests check_0031ec4127a1_19 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第三十条（节选）　市人民政府与株洲市、湘潭市人民政府共同建立机动车和非道路移动机械登记、检测、超标排放等相关信息共享机制，
制度建设动作核对
-/
def check_007f4facfc71_30 : Rule :=
  ⟨"市人民政府与株洲市、湘潭市人民政府", .stated, "共同", .establish, none, "机动车和非道路移动机械登记、检测、超标排放等相关信息共享机制"⟩
theorem rule_007f4facfc71_30 (e : Evidence) :
    review check_007f4facfc71_30 e = .matched ↔ confirmed check_007f4facfc71_30 e :=
  matched_iff check_007f4facfc71_30 e
example : tests check_007f4facfc71_30 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第十六条（节选）　灰汤地热资源的开采实行日限额、限时开采制度。
制度运行与推行核对
-/
def check_6e79316bbad8_16 : Rule :=
  ⟨"灰汤地热资源的开采", .stated, "", .operate, none, "日限额、限时开采制度"⟩
theorem rule_6e79316bbad8_16 (e : Evidence) :
    review check_6e79316bbad8_16 e = .matched ↔ confirmed check_6e79316bbad8_16 e :=
  matched_iff check_6e79316bbad8_16 e
example : tests check_6e79316bbad8_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第十八条（节选）　市人民政府建立轨道交通资产、资源注入机制和运营补贴机制。
制度建设动作核对
-/
def check_22e2bec29548_18 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "轨道交通资产、资源注入机制和运营补贴机制"⟩
theorem rule_22e2bec29548_18 (e : Evidence) :
    review check_22e2bec29548_18 e = .matched ↔ confirmed check_22e2bec29548_18 e :=
  matched_iff check_22e2bec29548_18 e
example : tests check_22e2bec29548_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
