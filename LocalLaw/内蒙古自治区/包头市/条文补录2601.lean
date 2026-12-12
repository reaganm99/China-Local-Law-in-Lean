import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第二十五条（节选）　违反本条例第十七条规定的，由劳动和社会保障、人事行政主管部门责令限期改正；
限期指令核对
-/
def check_114b03176ccc_25 : Rule := ⟨"违反本条例第十七条规定的", "劳动和社会保障、人事行政主管部门", "", .deadline, "改正"⟩
theorem rule_114b03176ccc_25 (e : Evidence) :
    review check_114b03176ccc_25 e = .matched ↔ matched check_114b03176ccc_25 e :=
  matched_iff check_114b03176ccc_25 e
example : tests check_114b03176ccc_25 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第六十六条（节选）　违反本条例第五十七条规定，自行开启水表封锁装置的，由供水主管部门责令改正，
责令事项核对
-/
def check_dd076b7da067_66 : Rule := ⟨"违反本条例第五十七条规定，自行开启水表封锁装置的", "供水主管部门", "", .unmarked, "改正"⟩
theorem rule_dd076b7da067_66 (e : Evidence) :
    review check_dd076b7da067_66 e = .matched ↔ matched check_dd076b7da067_66 e :=
  matched_iff check_dd076b7da067_66 e
example : tests check_dd076b7da067_66 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第三十七条（节选）　违反本条例第十六条规定，开发项目未经综合验收或者未办理分期验收手续即交付使用的，由市、旗县、矿区房产行政主管部门责令限期改正，
限期指令核对
-/
def check_8b7e46a3ca14_37 : Rule := ⟨"违反本条例第十六条规定，开发项目未经综合验收或者未办理分期验收手续即交付使用的", "市、旗县、矿区房产行政主管部门", "", .deadline, "改正"⟩
theorem rule_8b7e46a3ca14_37 (e : Evidence) :
    review check_8b7e46a3ca14_37 e = .matched ↔ matched check_8b7e46a3ca14_37 e :=
  matched_iff check_8b7e46a3ca14_37 e
example : tests check_8b7e46a3ca14_37 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第三十六条（节选）　违反本条例第十四条规定，绿化工程未在主体工程竣工后的第一个绿化季节内完成的，由市人民政府城市绿化主管部门责令限期改正，
限期指令核对
-/
def check_fb6ea4ccd338_36 : Rule := ⟨"违反本条例第十四条规定，绿化工程未在主体工程竣工后的第一个绿化季节内完成的", "市人民政府城市绿化主管部门", "", .deadline, "改正"⟩
theorem rule_fb6ea4ccd338_36 (e : Evidence) :
    review check_fb6ea4ccd338_36 e = .matched ↔ matched check_fb6ea4ccd338_36 e :=
  matched_iff check_fb6ea4ccd338_36 e
example : tests check_fb6ea4ccd338_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第四十二条（节选）　违反本条例第三十二条规定，重型货车集中停放场所的经营者未对停放场所和出入口道路采用硬化等措施防治扬尘污染的，由各旗县区人民政府城市管理部门责令限期改正；
限期指令核对
-/
def check_c5a1cc5473a8_42 : Rule := ⟨"违反本条例第三十二条规定，重型货车集中停放场所的经营者未对停放场所和出入口道路采用硬化等措施防治扬尘污染的", "各旗县区人民政府城市管理部门", "", .deadline, "改正"⟩
theorem rule_c5a1cc5473a8_42 (e : Evidence) :
    review check_c5a1cc5473a8_42 e = .matched ↔ matched check_c5a1cc5473a8_42 e :=
  matched_iff check_c5a1cc5473a8_42 e
example : tests check_c5a1cc5473a8_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第五十七条（节选）　违反本条例第四十四条规定，未将预防和制止家庭暴力纳入基层社会治理工作的，由基层社会治理主管部门责令改正，
责令事项核对
-/
def check_a0e9d924ed5c_57 : Rule := ⟨"违反本条例第四十四条规定，未将预防和制止家庭暴力纳入基层社会治理工作的", "基层社会治理主管部门", "", .unmarked, "改正"⟩
theorem rule_a0e9d924ed5c_57 (e : Evidence) :
    review check_a0e9d924ed5c_57 e = .matched ↔ matched check_a0e9d924ed5c_57 e :=
  matched_iff check_a0e9d924ed5c_57 e
example : tests check_a0e9d924ed5c_57 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
