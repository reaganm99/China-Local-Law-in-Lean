import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第四条（节选）　市人民政府建立历史文化名城保护重大事项统筹协调工作机制，
制度建设动作核对
-/
def check_9134ee6f3886_4 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "历史文化名城保护重大事项统筹协调工作机制"⟩
theorem rule_9134ee6f3886_4 (e : Evidence) :
    review check_9134ee6f3886_4 e = .matched ↔ confirmed check_9134ee6f3886_4 e :=
  matched_iff check_9134ee6f3886_4 e
example : tests check_9134ee6f3886_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第八条（节选）　市、县（区）人民政府住房和城乡建设主管部门会同相关部门健全投诉举报机制，
制度建设动作核对
-/
def check_3d6189a46710_8 : Rule :=
  ⟨"市、县（区）人民政府住房和城乡建设主管部门会同相关部门", .stated, "", .strengthen, none, "投诉举报机制"⟩
theorem rule_3d6189a46710_8 (e : Evidence) :
    review check_3d6189a46710_8 e = .matched ↔ confirmed check_3d6189a46710_8 e :=
  matched_iff check_3d6189a46710_8 e
example : tests check_3d6189a46710_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第二条（节选）　本市城市规划区以及市、县人民政府划定和公布的其他实行城市化管理区域内机动车停车场的规划、建设以及停车服务和管理，
制度运行与推行核对
-/
def check_892e1d1ea7c3_2 : Rule :=
  ⟨"本市城市规划区以及市、县人民政府划定和公布的其他", .stated, "", .operate, none, "城市化管理区域内机动车停车场的规划、建设以及停车服务和管理"⟩
theorem rule_892e1d1ea7c3_2 (e : Evidence) :
    review check_892e1d1ea7c3_2 e = .matched ↔ confirmed check_892e1d1ea7c3_2 e :=
  matched_iff check_892e1d1ea7c3_2 e
example : tests check_892e1d1ea7c3_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
