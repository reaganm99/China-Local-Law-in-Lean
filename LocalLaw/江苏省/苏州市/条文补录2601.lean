import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第二十八条（节选）　房地产经纪机构违反本条例第十八条第一款规定的，由住房城乡建设部门责令限期改正，
限期指令核对
-/
def check_04ff206d1311_28 : Rule := ⟨"房地产经纪机构违反本条例第十八条第一款规定的", "住房城乡建设部门", "", .deadline, "改正"⟩
theorem rule_04ff206d1311_28 (e : Evidence) :
    review check_04ff206d1311_28 e = .matched ↔ matched check_04ff206d1311_28 e :=
  matched_iff check_04ff206d1311_28 e
example : tests check_04ff206d1311_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第三十八条（节选）　网约车经营者不再具备线上线下服务能力的，由交通运输部门责令限期改正；
限期指令核对
-/
def check_b777bb285ffe_38 : Rule := ⟨"网约车经营者不再具备线上线下服务能力的", "交通运输部门", "", .deadline, "改正"⟩
theorem rule_b777bb285ffe_38 (e : Evidence) :
    review check_b777bb285ffe_38 e = .matched ↔ matched check_b777bb285ffe_38 e :=
  matched_iff check_b777bb285ffe_38 e
example : tests check_b777bb285ffe_38 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文节选
第三十九条（节选）　违反本条例第二十一条第一项规定，网约车聚合平台未履行核验、登记义务或者为未取得许可的网约车经营者提供网约车聚合服务的，由交通运输部门责令限期改正；
限期指令核对
-/
def check_b777bb285ffe_39 : Rule := ⟨"违反本条例第二十一条第一项规定，网约车聚合平台未履行核验、登记义务或者为未取得许可的网约车经营者提供网约车聚合服务的", "交通运输部门", "", .deadline, "改正"⟩
theorem rule_b777bb285ffe_39 (e : Evidence) :
    review check_b777bb285ffe_39 e = .matched ↔ matched check_b777bb285ffe_39 e :=
  matched_iff check_b777bb285ffe_39 e
example : tests check_b777bb285ffe_39 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《苏州市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c657b30728
原文节选
第二十七条（节选）　违反本条例第十三条第二款规定，排水设施未经验收或者验收不合格交付使用的，由排水行政主管部门责令改正，
责令事项核对
-/
def check_6104692c48a8_27 : Rule := ⟨"违反本条例第十三条第二款规定，排水设施未经验收或者验收不合格交付使用的", "排水行政主管部门", "", .unmarked, "改正"⟩
theorem rule_6104692c48a8_27 (e : Evidence) :
    review check_6104692c48a8_27 e = .matched ↔ matched check_6104692c48a8_27 e :=
  matched_iff check_6104692c48a8_27 e
example : tests check_6104692c48a8_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第四十一条（节选）　档案中介服务机构未按照规定备案的，由档案行政管理部门责令限期改正；
限期指令核对
-/
def check_3bcc3d766935_41 : Rule := ⟨"档案中介服务机构未按照规定备案的", "档案行政管理部门", "", .deadline, "改正"⟩
theorem rule_3bcc3d766935_41 (e : Evidence) :
    review check_3bcc3d766935_41 e = .matched ↔ matched check_3bcc3d766935_41 e :=
  matched_iff check_3bcc3d766935_41 e
example : tests check_3bcc3d766935_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
