import Std

/- 《湘西土家族苗族自治州花垣县矿山生态修复条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2025-01-23，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601951d8cc9f65b42
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州花垣县矿山生态修复条例»

/- 原文
第三条　县人民政府建立政府主导、分级负责、部门联动、社会参与的矿山生态修复工作制度。
自然资源部门对矿山生态修复相关工作实施统一监督管理并组织验收。农业农村、生态环境、应急管理、林业、水利及其他有关部门按照县人民政府分工开展联合现场巡查、执法及协助验收等工作。
乡（镇）人民政府、街道办事处应当配合做好辖区内矿山生态修复相关工作。
-/

/- 县级行政分工。自然资源部门统一监督管理并组织验收，乡镇政府和街道办事处配合。 -/
def art3NaturalResourcesDuties (unifiedOversight organizedAcceptance : Bool) : Bool :=
  unifiedOversight && organizedAcceptance

theorem naturalResourcesDuties_both (oversight acceptance : Bool) :
    art3NaturalResourcesDuties oversight acceptance = true ↔
      oversight = true ∧ acceptance = true := by
  cases oversight <;> cases acceptance <;> decide

example : art3NaturalResourcesDuties true true = true := by decide
example : art3NaturalResourcesDuties true false = false := by decide

/- 原文
第十条　县人民政府应当加强矿山生态修复宣传教育，增强全社会的矿山生态保护意识；建立矿山综合治理和生态修复举报机制。任何单位和个人都有权对不履行矿山生态修复责任、违法开采等行为向有关部门进行举报，接受举报的单位应当对举报人的相关信息予以保密，并及时调查核实处理。
-/

/- 举报受理单位的义务。受理单位对举报人相关信息保密，并及时调查核实处理。 -/
def art10ComplaintHandling (confidential timelyInvestigationAndDisposition : Bool) : Bool :=
  confidential && timelyInvestigationAndDisposition

theorem complaintHandling_both (confidential timely : Bool) :
    art10ComplaintHandling confidential timely = true ↔
      confidential = true ∧ timely = true := by
  cases confidential <;> cases timely <;> decide

example : art10ComplaintHandling true true = true := by decide
example : art10ComplaintHandling false true = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州花垣县矿山生态修复条例»
