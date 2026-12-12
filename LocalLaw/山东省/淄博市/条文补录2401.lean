import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第三条（节选）　区县人民政府应当将重点管理区范围及时向社会公布。
公示公开要求
-/
def check_6b7c0005acd7_3 : Rule := ⟨"区县人民政府", none, "将重点管理区范围及时", some "向社会", .publish, "公布", ""⟩
theorem rule_6b7c0005acd7_3 (e : Evidence) :
    review check_6b7c0005acd7_3 e = .missing ↔ gap check_6b7c0005acd7_3 e :=
  gap_iff check_6b7c0005acd7_3 e
example : tests check_6b7c0005acd7_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第三十二条（节选）　住宅使用说明书应当载明房屋平面布局、房屋结构图、附属设备等，
登记备案要求
-/
def check_a18af50f8859_32 : Rule := ⟨"住宅使用说明书", none, "", none, .register, "载明", "房屋平面布局、房屋结构图、附属设备等"⟩
theorem rule_a18af50f8859_32 (e : Evidence) :
    review check_a18af50f8859_32 e = .missing ↔ gap check_a18af50f8859_32 e :=
  gap_iff check_a18af50f8859_32 e
example : tests check_a18af50f8859_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第三十六条（节选）　房地产开发企业和商品房承销机构销售商品房，应当将开发项目公共服务配套设施的位置、规模、产权归属以及建设完成时间等内容在商品房销售场所醒目位置进行公示。
公示公开要求
-/
def check_a18af50f8859_36 : Rule := ⟨"房地产开发企业和商品房承销机构销售商品房，", none, "将开发项目公共服务配套设施的位置、规模、产权归属以及建设完成时间等内容在商品房销售场所醒目位置", some "进行", .publish, "公示", ""⟩
theorem rule_a18af50f8859_36 (e : Evidence) :
    review check_a18af50f8859_36 e = .missing ↔ gap check_a18af50f8859_36 e :=
  gap_iff check_a18af50f8859_36 e
example : tests check_a18af50f8859_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第二十四条（节选）　投标人根据招标文件载明的项目实际情况，拟在中标后将中标项目的部分非主体、非关键性工作进行分包的，应当在投标文件中载明。
登记备案要求
-/
def check_c4f65ec0abb4_24 : Rule := ⟨"投标人根据招标文件载明的项目实际情况，拟在中标后将中标项目的部分非主体、非关键性工作进行分包的，", none, "在投标文件中", none, .register, "载明", ""⟩
theorem rule_c4f65ec0abb4_24 (e : Evidence) :
    review check_c4f65ec0abb4_24 e = .missing ↔ gap check_c4f65ec0abb4_24 e :=
  gap_iff check_c4f65ec0abb4_24 e
example : tests check_c4f65ec0abb4_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第二十七条（节选）　业主大会会议召开十五日前，业主委员会应当通知全体业主，
通知告知要求
-/
def check_a19fcb1ab656_27 : Rule := ⟨"业主大会会议召开十五日前，业主委员会", none, "", none, .notify, "通知", "全体业主"⟩
theorem rule_a19fcb1ab656_27 (e : Evidence) :
    review check_a19fcb1ab656_27 e = .missing ↔ gap check_a19fcb1ab656_27 e :=
  gap_iff check_a19fcb1ab656_27 e
example : tests check_a19fcb1ab656_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第七十条（节选）　业主长期空置物业时，应当告知物业服务人，
通知告知要求
-/
def check_a19fcb1ab656_70 : Rule := ⟨"业主长期空置物业时，", none, "", none, .notify, "告知", "物业服务人"⟩
theorem rule_a19fcb1ab656_70 (e : Evidence) :
    review check_a19fcb1ab656_70 e = .missing ↔ gap check_a19fcb1ab656_70 e :=
  gap_iff check_a19fcb1ab656_70 e
example : tests check_a19fcb1ab656_70 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
