import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第二十四条（节选）　国外组织和个人利用已开放的城乡建设档案,应当按规定报经有关部门批准。
明示办理依据核对
-/
def check_f9d79e449f34_24 : Rule :=
  ⟨"国外组织和个人利用已开放的城乡建设档案,应当", false, "按规定", "报经有关部门批准", .rules, false⟩
theorem rule_f9d79e449f34_24 (e : Evidence) :
    review check_f9d79e449f34_24 e = .met ↔ observed check_f9d79e449f34_24 e :=
  met_iff check_f9d79e449f34_24 e
example : tests check_f9d79e449f34_24 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第十六条（节选）　在用机动车应当按照规定进行定期排放检验，
明示办理依据核对
-/
def check_007f4facfc71_16 : Rule :=
  ⟨"在用机动车应当", false, "按照规定", "进行定期排放检验", .rules, false⟩
theorem rule_007f4facfc71_16 (e : Evidence) :
    review check_007f4facfc71_16 e = .met ↔ observed check_007f4facfc71_16 e :=
  met_iff check_007f4facfc71_16 e
example : tests check_007f4facfc71_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第十六条（节选）　在符合水环境质量要求和重点水污染物排放总量控制的条件下，排污单位获得的主要污染物排污权可以依照有关规定转让。
可选办理依据核对
-/
def check_4f541893adba_16 : Rule :=
  ⟨"在符合水环境质量要求和重点水污染物排放总量控制的条件下，排污单位获得的主要污染物排污权可以", true, "依照有关规定", "转让", .rules, false⟩
theorem rule_4f541893adba_16 (e : Evidence) :
    review check_4f541893adba_16 e = .met ↔ observed check_4f541893adba_16 e :=
  met_iff check_4f541893adba_16 e
example : tests check_4f541893adba_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第三十八条（节选）　城市生活垃圾处理设施应当按照规定向社会开放。
明示办理依据核对
-/
def check_9a13eacbc090_38 : Rule :=
  ⟨"城市生活垃圾处理设施应当", false, "按照规定", "向社会开放", .rules, false⟩
theorem rule_9a13eacbc090_38 (e : Evidence) :
    review check_9a13eacbc090_38 e = .met ↔ observed check_9a13eacbc090_38 e :=
  met_iff check_9a13eacbc090_38 e
example : tests check_9a13eacbc090_38 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第二十一条（节选）　轨道交通建设单位、运营单位依法将与轨道交通运营服务直接相关的权益或者资产进行抵押、质押、置换，应当按照规定报市人民政府批准。
明示办理依据核对
-/
def check_22e2bec29548_21 : Rule :=
  ⟨"轨道交通建设单位、运营单位依法将与轨道交通运营服务直接相关的权益或者资产进行抵押、质押、置换，应当", false, "按照规定", "报市人民政府批准", .rules, false⟩
theorem rule_22e2bec29548_21 (e : Evidence) :
    review check_22e2bec29548_21 e = .met ↔ observed check_22e2bec29548_21 e :=
  met_iff check_22e2bec29548_21 e
example : tests check_22e2bec29548_21 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
