import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第十条（节选）　业主大会会议召开时，物业服务人应当予以协助，并在物业管理区域提供相应的人力、场地支持，
并列行为核对
-/
def check_f56bef3f9b7c_10 : Rule := ⟨"业主大会会议召开时，物业服务人", "予以协助", .none, "在物业管理区域提供相应的人力、场地支持"⟩
theorem rule_f56bef3f9b7c_10 (e : Evidence) :
    review check_f56bef3f9b7c_10 e = .met ↔ fulfilled check_f56bef3f9b7c_10 e :=
  met_iff check_f56bef3f9b7c_10 e
example : tests check_f56bef3f9b7c_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第十一条（节选）　街道办事处、乡镇人民政府应当派员列席业主大会会议并给予指导和协助。
并列行为核对
-/
def check_f56bef3f9b7c_11 : Rule := ⟨"街道办事处、乡镇人民政府", "派员列席业主大会会议", .none, "给予指导和协助"⟩
theorem rule_f56bef3f9b7c_11 (e : Evidence) :
    review check_f56bef3f9b7c_11 e = .met ↔ fulfilled check_f56bef3f9b7c_11 e :=
  met_iff check_f56bef3f9b7c_11 e
example : tests check_f56bef3f9b7c_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《信阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8
原文节选
第三十七条（节选）　县、区人民政府应当梳理涉及物业管理的行政处罚事项和执法主体，列出清单，并向社会公布。
并列公开核对
-/
def check_f56bef3f9b7c_37 : Rule := ⟨"县、区人民政府", "梳理涉及物业管理的行政处罚事项和执法主体，列出清单", .audience "向社会", "公布"⟩
theorem rule_f56bef3f9b7c_37 (e : Evidence) :
    review check_f56bef3f9b7c_37 e = .met ↔ fulfilled check_f56bef3f9b7c_37 e :=
  met_iff check_f56bef3f9b7c_37 e
example : tests check_f56bef3f9b7c_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第十七条（节选）　主要街道和重点区域建筑物、构筑物间，法律、法规规定隔离的，应当设置透景围墙、绿篱、栅栏、花坛、草坪等设施，并符合城市容貌标准，
并列行为核对
-/
def check_e96b4b3ef705_17 : Rule := ⟨"主要街道和重点区域建筑物、构筑物间，法律、法规规定隔离的，", "设置透景围墙、绿篱、栅栏、花坛、草坪等设施", .none, "符合城市容貌标准"⟩
theorem rule_e96b4b3ef705_17 (e : Evidence) :
    review check_e96b4b3ef705_17 e = .met ↔ fulfilled check_e96b4b3ef705_17 e :=
  met_iff check_e96b4b3ef705_17 e
example : tests check_e96b4b3ef705_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第三十四条（节选）　建设工程的施工现场应当设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施。
并列行为核对
-/
def check_e96b4b3ef705_34 : Rule := ⟨"建设工程的施工现场", "设置硬质围挡", .none, "采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施"⟩
theorem rule_e96b4b3ef705_34 (e : Evidence) :
    review check_e96b4b3ef705_34 e = .met ↔ fulfilled check_e96b4b3ef705_34 e :=
  met_iff check_e96b4b3ef705_34 e
example : tests check_e96b4b3ef705_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第十六条（节选）　准保护区内已建成的污染严重的项目，在准保护区划定之前经批准建设的，县人民政府应当采取措施，逐步将其搬出，并给予相应的补偿。
并列行为核对
-/
def check_d080b10cadfd_16 : Rule := ⟨"准保护区内已建成的污染严重的项目，在准保护区划定之前经批准建设的，县人民政府", "采取措施，逐步将其搬出", .none, "给予相应的补偿"⟩
theorem rule_d080b10cadfd_16 (e : Evidence) :
    review check_d080b10cadfd_16 e = .met ↔ fulfilled check_d080b10cadfd_16 e :=
  met_iff check_d080b10cadfd_16 e
example : tests check_d080b10cadfd_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
