import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第三十一条（节选）　供水单位应通过更新改造供水设施设备、加强工程运行调度、完善净水工艺等措施，做好农村供水工程夏季雨后水质浑浊、低温冰冻停水等易发问题防范应对，
列明手段与对应事项核对
-/
def check_30ee02ec2b22_31 : Rule :=
  ⟨"供水单位应通过", ["更新改造供水设施设备", "加强工程运行调度", "完善净水工艺"], "措施", "做好农村供水工程夏季雨后水质浑浊、低温冰冻停水等易发问题防范应对"⟩
theorem rule_30ee02ec2b22_31 (e : Evidence) :
    review check_30ee02ec2b22_31 e = .listed ↔ matched check_30ee02ec2b22_31 e :=
  listed_iff check_30ee02ec2b22_31 e
example : tests check_30ee02ec2b22_31 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《汉中市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
原文节选
第二十条（节选）　汉中市人民政府文化主管部门应当加强与安康市、商洛市相关部门之间的工作协作，通过区域会商、信息共享等方式，提高陕南民歌保护传承发展水平。
列明手段与对应事项核对
-/
def check_9d6f774e93e3_20 : Rule :=
  ⟨"汉中市人民政府文化主管部门应当加强与安康市、商洛市相关部门之间的工作协作，通过", ["区域会商", "信息共享"], "方式", "提高陕南民歌保护传承发展水平"⟩
theorem rule_9d6f774e93e3_20 (e : Evidence) :
    review check_9d6f774e93e3_20 e = .listed ↔ matched check_9d6f774e93e3_20 e :=
  listed_iff check_9d6f774e93e3_20 e
example : tests check_9d6f774e93e3_20 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第十六条（节选）　宁强县人民政府应通过提升防洪工程水平、完善防洪排涝设施、加强监测预警等措施，做好青木川名镇洪涝灾害防范应对，
列明手段与对应事项核对
-/
def check_eba5f5834ae0_16 : Rule :=
  ⟨"宁强县人民政府应通过", ["提升防洪工程水平", "完善防洪排涝设施", "加强监测预警"], "措施", "做好青木川名镇洪涝灾害防范应对"⟩
theorem rule_eba5f5834ae0_16 (e : Evidence) :
    review check_eba5f5834ae0_16 e = .listed ↔ matched check_eba5f5834ae0_16 e :=
  listed_iff check_eba5f5834ae0_16 e
example : tests check_eba5f5834ae0_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
