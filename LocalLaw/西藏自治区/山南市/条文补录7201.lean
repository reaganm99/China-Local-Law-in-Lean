import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第十一条（节选）　本市行政区域内的红色文化资源实行名录管理。
制度运行与推行核对
-/
def check_5b6f965d9a34_11 : Rule :=
  ⟨"本市行政区域内的红色文化资源", .stated, "", .operate, none, "名录管理"⟩
theorem rule_5b6f965d9a34_11 (e : Evidence) :
    review check_5b6f965d9a34_11 e = .matched ↔ confirmed check_5b6f965d9a34_11 e :=
  matched_iff check_5b6f965d9a34_11 e
example : tests check_5b6f965d9a34_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第二十一条（节选）　市、县人民政府实行羊卓雍错水资源保护制度，
制度运行与推行核对
-/
def check_0a781e34c219_21 : Rule :=
  ⟨"市、县人民政府", .stated, "", .operate, none, "羊卓雍错水资源保护制度"⟩
theorem rule_0a781e34c219_21 (e : Evidence) :
    review check_0a781e34c219_21 e = .matched ↔ confirmed check_0a781e34c219_21 e :=
  matched_iff check_0a781e34c219_21 e
example : tests check_0a781e34c219_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第四十一条（节选）　市人民政府与拉萨市、日喀则市、林芝市人民政府共同建立跨市联席会议协调联动机制，
制度建设动作核对
-/
def check_c45053ce1cc2_41 : Rule :=
  ⟨"市人民政府与拉萨市、日喀则市、林芝市人民政府", .stated, "共同", .establish, none, "跨市联席会议协调联动机制"⟩
theorem rule_c45053ce1cc2_41 (e : Evidence) :
    review check_c45053ce1cc2_41 e = .matched ↔ confirmed check_c45053ce1cc2_41 e :=
  matched_iff check_c45053ce1cc2_41 e
example : tests check_c45053ce1cc2_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第四十二条（节选）　市人民政府与拉萨市、日喀则市、林芝市人民政府共同建立信息共享机制，
制度建设动作核对
-/
def check_c45053ce1cc2_42 : Rule :=
  ⟨"市人民政府与拉萨市、日喀则市、林芝市人民政府", .stated, "共同", .establish, none, "信息共享机制"⟩
theorem rule_c45053ce1cc2_42 (e : Evidence) :
    review check_c45053ce1cc2_42 e = .matched ↔ confirmed check_c45053ce1cc2_42 e :=
  matched_iff check_c45053ce1cc2_42 e
example : tests check_c45053ce1cc2_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第四十四条（节选）　市、雅鲁藏布江流域县（区）司法机关与相邻市、县同级司法机关协同建立流域保护司法工作协作机制，
制度建设动作核对
-/
def check_c45053ce1cc2_44 : Rule :=
  ⟨"市、雅鲁藏布江流域县（区）司法机关与相邻市、县同级司法机关", .stated, "协同", .establish, none, "流域保护司法工作协作机制"⟩
theorem rule_c45053ce1cc2_44 (e : Evidence) :
    review check_c45053ce1cc2_44 e = .matched ↔ confirmed check_c45053ce1cc2_44 e :=
  matched_iff check_c45053ce1cc2_44 e
example : tests check_c45053ce1cc2_44 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
