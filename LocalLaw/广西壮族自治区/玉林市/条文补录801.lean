import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第四条（节选）　环境保护行政主管部门负责九洲江流域水质保护的统一监督管理工作。
直接负责事项
-/
def check_5958eb69a7e1_4 : Rule := ⟨.direct, "环境保护行政主管部门", "九洲江流域水质保护的统一监督管理工作"⟩
theorem rule_5958eb69a7e1_4 (x : Record) :
    assess check_5958eb69a7e1_4 x = .missing ↔
      x.inScope check_5958eb69a7e1_4.office check_5958eb69a7e1_4.matter = .yes ∧
      allocation check_5958eb69a7e1_4 x = .yes ∧ x.performed check_5958eb69a7e1_4.office check_5958eb69a7e1_4.matter = .no :=
  missing_iff _ _
example : tests check_5958eb69a7e1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第二条（节选）　市人民政府优化营商环境建设办公室负责统筹推动、组织协调、监督指导优化营商环境日常工作；
直接负责事项
-/
def check_5098b20a3cfb_2 : Rule := ⟨.direct, "市人民政府优化营商环境建设办公室", "统筹推动、组织协调、监督指导优化营商环境日常工作"⟩
theorem rule_5098b20a3cfb_2 (x : Record) :
    assess check_5098b20a3cfb_2 x = .missing ↔
      x.inScope check_5098b20a3cfb_2.office check_5098b20a3cfb_2.matter = .yes ∧
      allocation check_5098b20a3cfb_2 x = .yes ∧ x.performed check_5098b20a3cfb_2.office check_5098b20a3cfb_2.matter = .no :=
  missing_iff _ _
example : tests check_5098b20a3cfb_2 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第十二条（节选）　市、县（市、区）人民政府工业和信息化、人力资源和社会保障、科技、大数据发展和政务服务、商务、市场监督管理等部门应当按照各自职责组织中小企业各类人员参加培训。
职责分工事项
-/
def check_5098b20a3cfb_12 : Rule := ⟨.allocated, "市、县（市、区）人民政府工业和信息化、人力资源和社会保障、科技、大数据发展和政务服务、商务、市场监督管理等部门", "组织中小企业各类人员参加培训"⟩
theorem rule_5098b20a3cfb_12 (x : Record) :
    assess check_5098b20a3cfb_12 x = .missing ↔
      x.inScope check_5098b20a3cfb_12.office check_5098b20a3cfb_12.matter = .yes ∧
      allocation check_5098b20a3cfb_12 x = .yes ∧ x.performed check_5098b20a3cfb_12.office check_5098b20a3cfb_12.matter = .no :=
  missing_iff _ _
example : tests check_5098b20a3cfb_12 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第六条（节选）　市、县（市、区）人民政府文化主管部门负责对传统村落内的文物、历史建筑、非物质文化遗产等保护工作实施监督管理。
直接负责事项
-/
def check_654e8fc2e62e_6 : Rule := ⟨.direct, "市、县（市、区）人民政府文化主管部门", "对传统村落内的文物、历史建筑、非物质文化遗产等保护工作实施监督管理"⟩
theorem rule_654e8fc2e62e_6 (x : Record) :
    assess check_654e8fc2e62e_6 x = .missing ↔
      x.inScope check_654e8fc2e62e_6.office check_654e8fc2e62e_6.matter = .yes ∧
      allocation check_654e8fc2e62e_6 x = .yes ∧ x.performed check_654e8fc2e62e_6.office check_654e8fc2e62e_6.matter = .no :=
  missing_iff _ _
example : tests check_654e8fc2e62e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第四条（节选）　城市市容和环境卫生行政主管部门负责本辖区的市容和环境卫生管理工作。
直接负责事项
-/
def check_cd9587d1fa35_4 : Rule := ⟨.direct, "城市市容和环境卫生行政主管部门", "本辖区的市容和环境卫生管理工作"⟩
theorem rule_cd9587d1fa35_4 (x : Record) :
    assess check_cd9587d1fa35_4 x = .missing ↔
      x.inScope check_cd9587d1fa35_4.office check_cd9587d1fa35_4.matter = .yes ∧
      allocation check_cd9587d1fa35_4 x = .yes ∧ x.performed check_cd9587d1fa35_4.office check_cd9587d1fa35_4.matter = .no :=
  missing_iff _ _
example : tests check_cd9587d1fa35_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第四十八条（节选）　城市市容和环境卫生行政主管部门负责城市粪便处置的管理工作。
直接负责事项
-/
def check_cd9587d1fa35_48 : Rule := ⟨.direct, "城市市容和环境卫生行政主管部门", "城市粪便处置的管理工作"⟩
theorem rule_cd9587d1fa35_48 (x : Record) :
    assess check_cd9587d1fa35_48 x = .missing ↔
      x.inScope check_cd9587d1fa35_48.office check_cd9587d1fa35_48.matter = .yes ∧
      allocation check_cd9587d1fa35_48 x = .yes ∧ x.performed check_cd9587d1fa35_48.office check_cd9587d1fa35_48.matter = .no :=
  missing_iff _ _
example : tests check_cd9587d1fa35_48 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第五条（节选）　市、县（市、区）人民政府文化和旅游主管部门负责本行政区域内文化和旅游融合发展的指导、协调、服务和监督管理工作。
直接负责事项
-/
def check_7fd1e2458ee1_5 : Rule := ⟨.direct, "市、县（市、区）人民政府文化和旅游主管部门", "本行政区域内文化和旅游融合发展的指导、协调、服务和监督管理工作"⟩
theorem rule_7fd1e2458ee1_5 (x : Record) :
    assess check_7fd1e2458ee1_5 x = .missing ↔
      x.inScope check_7fd1e2458ee1_5.office check_7fd1e2458ee1_5.matter = .yes ∧
      allocation check_7fd1e2458ee1_5 x = .yes ∧ x.performed check_7fd1e2458ee1_5.office check_7fd1e2458ee1_5.matter = .no :=
  missing_iff _ _
example : tests check_7fd1e2458ee1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第五条（节选）　农业农村部门负责秸秆肥料化、饲料化、基料化利用相关工作。
直接负责事项
-/
def check_3d3bfb6d609e_5 : Rule := ⟨.direct, "农业农村部门", "秸秆肥料化、饲料化、基料化利用相关工作"⟩
theorem rule_3d3bfb6d609e_5 (x : Record) :
    assess check_3d3bfb6d609e_5 x = .missing ↔
      x.inScope check_3d3bfb6d609e_5.office check_3d3bfb6d609e_5.matter = .yes ∧
      allocation check_3d3bfb6d609e_5 x = .yes ∧ x.performed check_3d3bfb6d609e_5.office check_3d3bfb6d609e_5.matter = .no :=
  missing_iff _ _
example : tests check_3d3bfb6d609e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第七十五条（节选）　常务委员会法制工作机构负责本市地方性法规的印制、汇编的审定工作。
直接负责事项
-/
def check_ff8c0b74d175_75 : Rule := ⟨.direct, "常务委员会法制工作机构", "本市地方性法规的印制、汇编的审定工作"⟩
theorem rule_ff8c0b74d175_75 (x : Record) :
    assess check_ff8c0b74d175_75 x = .missing ↔
      x.inScope check_ff8c0b74d175_75.office check_ff8c0b74d175_75.matter = .yes ∧
      allocation check_ff8c0b74d175_75 x = .yes ∧ x.performed check_ff8c0b74d175_75.office check_ff8c0b74d175_75.matter = .no :=
  missing_iff _ _
example : tests check_ff8c0b74d175_75 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第十条（节选）　绩效管理工作机构负责对绩效管理考评单位、绩效责任单位报送的年度绩效目标进行审定。
直接负责事项
-/
def check_9e157b928472_10 : Rule := ⟨.direct, "绩效管理工作机构", "对绩效管理考评单位、绩效责任单位报送的年度绩效目标进行审定"⟩
theorem rule_9e157b928472_10 (x : Record) :
    assess check_9e157b928472_10 x = .missing ↔
      x.inScope check_9e157b928472_10.office check_9e157b928472_10.matter = .yes ∧
      allocation check_9e157b928472_10 x = .yes ∧ x.performed check_9e157b928472_10.office check_9e157b928472_10.matter = .no :=
  missing_iff _ _
example : tests check_9e157b928472_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《玉林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263
原文节选
第四条（节选）　公安机关负责烟花爆竹燃放的公共安全管理工作。
直接负责事项
-/
def check_5d82162787d4_4 : Rule := ⟨.direct, "公安机关", "烟花爆竹燃放的公共安全管理工作"⟩
theorem rule_5d82162787d4_4 (x : Record) :
    assess check_5d82162787d4_4 x = .missing ↔
      x.inScope check_5d82162787d4_4.office check_5d82162787d4_4.matter = .yes ∧
      allocation check_5d82162787d4_4 x = .yes ∧ x.performed check_5d82162787d4_4.office check_5d82162787d4_4.matter = .no :=
  missing_iff _ _
example : tests check_5d82162787d4_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
