import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第七十五条（节选）　已取得建设工程规划许可证的建设项目，建设单位或者个人未申请验线或者经验线不合格擅自建设的，由建设工程规划许可证颁发机关责令停止建设，
责令事项核对
-/
def check_67ab0d795a1d_75 : Rule := ⟨"已取得建设工程规划许可证的建设项目，建设单位或者个人未申请验线或者经验线不合格擅自建设的", "建设工程规划许可证颁发机关", "", .unmarked, "停止建设"⟩
theorem rule_67ab0d795a1d_75 (e : Evidence) :
    review check_67ab0d795a1d_75 e = .matched ↔ matched check_67ab0d795a1d_75 e :=
  matched_iff check_67ab0d795a1d_75 e
example : tests check_67ab0d795a1d_75 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第五十二条（节选）　建设单位违反本条例第十八条规定，城市供水工程竣工后未经验收或者验收不合格擅自投入使用的，由城市供水主管部门责令改正，
责令事项核对
-/
def check_8f7c494d0a49_52 : Rule := ⟨"建设单位违反本条例第十八条规定，城市供水工程竣工后未经验收或者验收不合格擅自投入使用的", "城市供水主管部门", "", .unmarked, "改正"⟩
theorem rule_8f7c494d0a49_52 (e : Evidence) :
    review check_8f7c494d0a49_52 e = .matched ↔ matched check_8f7c494d0a49_52 e :=
  matched_iff check_8f7c494d0a49_52 e
example : tests check_8f7c494d0a49_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第三十条（节选）　违反本条例第十六条、第十八条规定，工业遗产保护责任人不依法履行日常维护管理、监测、建立档案等保护责任的，由所在地人民政府工业和信息化主管部门责令限期改正；
限期指令核对
-/
def check_ea45c1d5c9d0_30 : Rule := ⟨"违反本条例第十六条、第十八条规定，工业遗产保护责任人不依法履行日常维护管理、监测、建立档案等保护责任的", "所在地人民政府工业和信息化主管部门", "", .deadline, "改正"⟩
theorem rule_ea45c1d5c9d0_30 (e : Evidence) :
    review check_ea45c1d5c9d0_30 e = .matched ↔ matched check_ea45c1d5c9d0_30 e :=
  matched_iff check_ea45c1d5c9d0_30 e
example : tests check_ea45c1d5c9d0_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第四十条（节选）　违反本条例第十条规定，擅自投入使用未经验收或者验收不合格的市政工程设施的，由市政工程设施主管部门责令限期改正，
限期指令核对
-/
def check_935e61382b9c_40 : Rule := ⟨"违反本条例第十条规定，擅自投入使用未经验收或者验收不合格的市政工程设施的", "市政工程设施主管部门", "", .deadline, "改正"⟩
theorem rule_935e61382b9c_40 (e : Evidence) :
    review check_935e61382b9c_40 e = .matched ↔ matched check_935e61382b9c_40 e :=
  matched_iff check_935e61382b9c_40 e
example : tests check_935e61382b9c_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文节选
第三十条（节选）　采供血机构或者医疗机构违反本条例第十一条第二款、第十二条、第十三条、第十五条、第十七条、第二十五条第三款规定的，由卫生行政主管部门责令改正，
责令事项核对
-/
def check_effd397e1e1c_30 : Rule := ⟨"采供血机构或者医疗机构违反本条例第十一条第二款、第十二条、第十三条、第十五条、第十七条、第二十五条第三款规定的", "卫生行政主管部门", "", .unmarked, "改正"⟩
theorem rule_effd397e1e1c_30 (e : Evidence) :
    review check_effd397e1e1c_30 e = .matched ↔ matched check_effd397e1e1c_30 e :=
  matched_iff check_effd397e1e1c_30 e
example : tests check_effd397e1e1c_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文节选
第三十九条（节选）　违反本条例第二十三条规定的，由邮政管理部门责令限期改正，
限期指令核对
-/
def check_6489091798a8_39 : Rule := ⟨"违反本条例第二十三条规定的", "邮政管理部门", "", .deadline, "改正"⟩
theorem rule_6489091798a8_39 (e : Evidence) :
    review check_6489091798a8_39 e = .matched ↔ matched check_6489091798a8_39 e :=
  matched_iff check_6489091798a8_39 e
example : tests check_6489091798a8_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
