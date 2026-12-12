import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第二十三条（节选）　违反本条例规定，在批准临时占用的中小学校、幼儿园规划预留用地内建设永久性建筑物、构筑物以及其他设施，或者在中小学校、幼儿园现有用地内兴建教工家属住宅和与教学无关的建筑物、构筑物以及其他设施的，由规划主管部门责令停止建设，
责令事项核对
-/
def check_913ff38b5243_23 : Rule := ⟨"违反本条例规定，在批准临时占用的中小学校、幼儿园规划预留用地内建设永久性建筑物、构筑物以及其他设施，或者在中小学校、幼儿园现有用地内兴建教工家属住宅和与教学无关的建筑物、构筑物以及其他设施的", "规划主管部门", "", .unmarked, "停止建设"⟩
theorem rule_913ff38b5243_23 (e : Evidence) :
    review check_913ff38b5243_23 e = .matched ↔ matched check_913ff38b5243_23 e :=
  matched_iff check_913ff38b5243_23 e
example : tests check_913ff38b5243_23 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第四十五条（节选）　侵占公共体育设施预留用地或者擅自改变其用途的，由自然资源主管部门责令限期改正，
限期指令核对
-/
def check_4e84499d2e10_45 : Rule := ⟨"侵占公共体育设施预留用地或者擅自改变其用途的", "自然资源主管部门", "", .deadline, "改正"⟩
theorem rule_4e84499d2e10_45 (e : Evidence) :
    review check_4e84499d2e10_45 e = .matched ↔ matched check_4e84499d2e10_45 e :=
  matched_iff check_4e84499d2e10_45 e
example : tests check_4e84499d2e10_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第二十九条（节选）　违反本条例规定，建设单位未取得建设工程规划许可或者未按照建设工程规划许可的规定进行建设的，由规划主管部门责令改正，
责令事项核对
-/
def check_42b2fb308f78_29 : Rule := ⟨"违反本条例规定，建设单位未取得建设工程规划许可或者未按照建设工程规划许可的规定进行建设的", "规划主管部门", "", .unmarked, "改正"⟩
theorem rule_42b2fb308f78_29 (e : Evidence) :
    review check_42b2fb308f78_29 e = .matched ↔ matched check_42b2fb308f78_29 e :=
  matched_iff check_42b2fb308f78_29 e
example : tests check_42b2fb308f78_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第四十三条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证许可内容进行建设的，由市、县（市）自然资源主管部门责令停止建设；
责令事项核对
-/
def check_1b8f1ea5abd0_43 : Rule := ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证许可内容进行建设的", "市、县（市）自然资源主管部门", "", .unmarked, "停止建设"⟩
theorem rule_1b8f1ea5abd0_43 (e : Evidence) :
    review check_1b8f1ea5abd0_43 e = .matched ↔ matched check_1b8f1ea5abd0_43 e :=
  matched_iff check_1b8f1ea5abd0_43 e
example : tests check_1b8f1ea5abd0_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第三十五条（节选）　违反本条例规定，未签订供热入网协议或者未在供热行政主管部门备案擅自接入供热管网的，由供热行政主管部门责令改正，
责令事项核对
-/
def check_7643bc850a98_35 : Rule := ⟨"违反本条例规定，未签订供热入网协议或者未在供热行政主管部门备案擅自接入供热管网的", "供热行政主管部门", "", .unmarked, "改正"⟩
theorem rule_7643bc850a98_35 (e : Evidence) :
    review check_7643bc850a98_35 e = .matched ↔ matched check_7643bc850a98_35 e :=
  matched_iff check_7643bc850a98_35 e
example : tests check_7643bc850a98_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第四十一条（节选）　违反本条例规定，擅自转让房地产开发项目的，由自然资源主管部门责令停止违法行为，
责令事项核对
-/
def check_1b968d79ad37_41 : Rule := ⟨"违反本条例规定，擅自转让房地产开发项目的", "自然资源主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_1b968d79ad37_41 (e : Evidence) :
    review check_1b968d79ad37_41 e = .matched ↔ matched check_1b968d79ad37_41 e :=
  matched_iff check_1b968d79ad37_41 e
example : tests check_1b968d79ad37_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第四十二条（节选）　违反本条例规定，擅自预售商品房的，由房地产开发主管部门责令停止违法行为，
责令事项核对
-/
def check_1b968d79ad37_42 : Rule := ⟨"违反本条例规定，擅自预售商品房的", "房地产开发主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_1b968d79ad37_42 (e : Evidence) :
    review check_1b968d79ad37_42 e = .matched ↔ matched check_1b968d79ad37_42 e :=
  matched_iff check_1b968d79ad37_42 e
example : tests check_1b968d79ad37_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第四十条（节选）　违反本条例规定，未取得相应等级资质证书、超出资质许可范围从事建筑节能检测活动和建筑能源利用效率测评，或者出具虚假检测结果和报告的，由县级以上人民政府建设主管部门责令改正，
责令事项核对
-/
def check_7a9044e63150_40 : Rule := ⟨"违反本条例规定，未取得相应等级资质证书、超出资质许可范围从事建筑节能检测活动和建筑能源利用效率测评，或者出具虚假检测结果和报告的", "县级以上人民政府建设主管部门", "", .unmarked, "改正"⟩
theorem rule_7a9044e63150_40 (e : Evidence) :
    review check_7a9044e63150_40 e = .matched ↔ matched check_7a9044e63150_40 e :=
  matched_iff check_7a9044e63150_40 e
example : tests check_7a9044e63150_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第十七条（节选）　违反本条例规定，以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车排放检验或者破坏、拆除、篡改、屏蔽、伪造机动车排放控制系统的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_ea280a278b33_17 : Rule := ⟨"违反本条例规定，以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车排放检验或者破坏、拆除、篡改、屏蔽、伪造机动车排放控制系统的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_ea280a278b33_17 (e : Evidence) :
    review check_ea280a278b33_17 e = .matched ↔ matched check_ea280a278b33_17 e :=
  matched_iff check_ea280a278b33_17 e
example : tests check_ea280a278b33_17 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第四十六条（节选）　未经批准擅自取水或者未依照批准的取水许可规定条件取水的，由县（市、区）人民政府水行政主管部门责令停止违法行为，
责令事项核对
-/
def check_7a952116babf_46 : Rule := ⟨"未经批准擅自取水或者未依照批准的取水许可规定条件取水的", "县（市、区）人民政府水行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_7a952116babf_46 (e : Evidence) :
    review check_7a952116babf_46 e = .matched ↔ matched check_7a952116babf_46 e :=
  matched_iff check_7a952116babf_46 e
example : tests check_7a952116babf_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《银川市牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4
原文节选
第十四条（节选）　县（区、市）城市管理部门违反牌匾标识设置规划审批牌匾标识的，由市城市管理部门责令改正，
责令事项核对
-/
def check_246ce45bf2fa_14 : Rule := ⟨"县（区、市）城市管理部门违反牌匾标识设置规划审批牌匾标识的", "市城市管理部门", "", .unmarked, "改正"⟩
theorem rule_246ce45bf2fa_14 (e : Evidence) :
    review check_246ce45bf2fa_14 e = .matched ↔ matched check_246ce45bf2fa_14 e :=
  matched_iff check_246ce45bf2fa_14 e
example : tests check_246ce45bf2fa_14 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第二十一条（节选）　违反本条例第十二条规定的，由市文物行政部门责令改正，
责令事项核对
-/
def check_00cc04e32c86_21 : Rule := ⟨"违反本条例第十二条规定的", "市文物行政部门", "", .unmarked, "改正"⟩
theorem rule_00cc04e32c86_21 (e : Evidence) :
    review check_00cc04e32c86_21 e = .matched ↔ matched check_00cc04e32c86_21 e :=
  matched_iff check_00cc04e32c86_21 e
example : tests check_00cc04e32c86_21 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第二十七条（节选）　违反本条例第九条规定，未经批准从事餐厨垃圾经营性收集、运输或者处置活动的，由县（市、区）餐厨垃圾主管部门责令停止违法行为，
责令事项核对
-/
def check_9ae426393193_27 : Rule := ⟨"违反本条例第九条规定，未经批准从事餐厨垃圾经营性收集、运输或者处置活动的", "县（市、区）餐厨垃圾主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_9ae426393193_27 (e : Evidence) :
    review check_9ae426393193_27 e = .matched ↔ matched check_9ae426393193_27 e :=
  matched_iff check_9ae426393193_27 e
example : tests check_9ae426393193_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
