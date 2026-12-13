import Std

/- 《临沧市城乡清洁条例》
临沧市人民代表大会常务委员会 · 索引公布日 2018-12-12，施行日 2018-12-12
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
-/

namespace LocalLaw.«云南省».«临沧市».«临沧市城乡清洁条例»

/- 原文
第三条　城乡清洁坚持政府主导、社会参与、人人有责、多元投入、属地管理、依法治理的原则。
-/

/- 城乡清洁原则。城乡清洁坚持原文列举的六项原则 -/
def cleaningPrinciple : String → String
  | "政府主导" => "城乡清洁原则"
  | "社会参与" => "城乡清洁原则"
  | "人人有责" => "城乡清洁原则"
  | "多元投入" => "城乡清洁原则"
  | "属地管理" => "城乡清洁原则"
  | "依法治理" => "城乡清洁原则"
  | _ => "不适用"

theorem cleaningPrincipleFirstCase : cleaningPrinciple "政府主导" = "城乡清洁原则" := by decide

example : cleaningPrinciple "依法治理" = "城乡清洁原则" := by decide
example : cleaningPrinciple "未列举情形" = "不适用" := by decide

/- 原文
第三十条　乡村清洁责任区划分：
（一）乡（镇）人民政府所在地集镇及乡（镇、街道）辖区农村集贸市场由乡（镇）人民政府、街道办事处负责；
（二）农村村庄由村民委员会和村民小组负责；
（三）国有林场、农场由其管理机构负责，农村集体土地和山林由产权人或者经营者、管理者负责；
（四）旅游景区（景点）、自然保护区由管理机构负责，自然形成且没有管理机构的景区（景点）由所在地的乡（镇）人民政府负责；
（五）乡（镇、街道）、农场的公园、广场、公厕、桥梁等公共区域，由乡（镇）人民政府、街道办事处、农场管理委员会负责；
（六）行政村、自然村（寨）的公园、广场、公厕、桥梁等公共区域，由村民委员会、村民小组负责；
（七）寺观、庙宇、教堂、公墓等场所，由管理者负责；
（八）国道、省道、县道及其用地由公路管理、公路路政、交通运输等主管部门负责；
（九）乡道及其用地由乡（镇）人民政府负责；
（十）村道及其用地由村民委员会、村民小组负责；
（十一）社会投资建设的道路由产权人或者受益者负责；
（十二）高等级公路服务区、公路沿线加油站、铁路及火车站（点）、机场、汽车服务站（点）、码头及其附属设施，由产权人、经营者或者管理者负责；
（十三）产权明晰的水域由产权人或者管理者负责；其他水域由所在地的乡（镇）人民政府、街道办事处、农场管理委员会、村（居）民委员会负责；
（十四）航道由航道管理机构负责；
（十五）农村集中式饮水水源地由受益人集体负责。
-/

/- 乡村清洁责任区。按照场所类别对应清洁责任主体 -/
def ruralCleaningResponsibility : String → String
  | "乡镇政府所在地集镇及农村集贸市场" => "乡镇政府、街道办事处"
  | "农村村庄" => "村委会和村民小组"
  | "国有林场、农场" => "管理机构"
  | "农村集体土地和山林" => "产权人、经营者或者管理者"
  | "一般旅游景区及自然保护区" => "管理机构"
  | "自然形成且无管理机构的景区" => "所在地乡镇政府"
  | "乡镇街道农场公共区域" => "乡镇政府、街道办事处、农场管理委员会"
  | "行政村及自然村公共区域" => "村委会、村民小组"
  | "寺观庙宇教堂公墓" => "管理者"
  | "国道省道县道及用地" => "公路管理、公路路政、交通运输等主管部门"
  | "乡道及用地" => "乡镇政府"
  | "村道及用地" => "村委会、村民小组"
  | "社会投资建设道路" => "产权人或者受益者"
  | "高等级公路服务区等交通设施" => "产权人、经营者或者管理者"
  | "产权明晰的水域" => "产权人或者管理者"
  | "其他水域" => "所在地乡镇政府、街道办事处、农场管理委员会、村居民委员会"
  | "航道" => "航道管理机构"
  | "农村集中式饮水水源地" => "受益人集体"
  | _ => "不适用"

theorem ruralCleaningResponsibilityFirstCase : ruralCleaningResponsibility "乡镇政府所在地集镇及农村集贸市场" = "乡镇政府、街道办事处" := by decide

example : ruralCleaningResponsibility "农村集中式饮水水源地" = "受益人集体" := by decide
example : ruralCleaningResponsibility "未列举情形" = "不适用" := by decide

/- 原文
第三十四条　市、县（区）农业农村行政主管部门应当会同有关部门科学制定畜禽产业发展规划，鼓励发展人畜分离、集中圈养、种养结合的健康生态环保养殖业。
规模化畜禽养殖场（区）、畜禽屠宰场（户）选址应当符合防疫条件，粪便应当进行无害化处理，污水应当达标排放。
-/

/- 畜禽产业规划及环境要求。市、县区农业农村行政主管部门会同有关部门制定规划；就规模化养殖和屠宰场所核验粪便无害化处理及污水达标排放 -/
def livestockWasteRequirements (manureTreatedHarmlessly dischargeMeetsStandards : Bool) : Bool :=
  manureTreatedHarmlessly && dischargeMeetsStandards

theorem livestockWasteRequirementsMet :
    livestockWasteRequirements true true = true := by decide

example : livestockWasteRequirements true true = true := by decide
example : livestockWasteRequirements false true = false := by decide

/- 原文
第四十三条　违反本条例第二十九条第四项、第三十七条规定的，由有关执法机构依照《中华人民共和国水污染防治法》等法律法规的规定予以处罚。
-/

/- 处罚转致。违反第二十九条第四项或第三十七条，由有关执法机构依水污染防治法等规定处罚 -/
def cleaningPenaltyReferrals : String → String
  | "第二十九条第四项" => "有关执法机构依法处罚"
  | "第三十七条" => "有关执法机构依法处罚"
  | _ => "不适用"

theorem cleaningPenaltyReferralsFirstCase : cleaningPenaltyReferrals "第二十九条第四项" = "有关执法机构依法处罚" := by decide

example : cleaningPenaltyReferrals "第三十七条" = "有关执法机构依法处罚" := by decide
example : cleaningPenaltyReferrals "未列举情形" = "不适用" := by decide

/- 原文
第四十五条　工业、建筑、医疗、屠宰、生物制品制造等单位产生的废弃物，按照有关法律法规处理。
-/

/- 废弃物处理的法律适用。就工业及建筑废弃物转致有关法律法规 -/
def wasteDisposalReferral : String → String
  | "工业单位废弃物" => "按照有关法律法规处理"
  | "建筑单位废弃物" => "按照有关法律法规处理"
  | _ => "不适用"

theorem wasteDisposalReferralFirstCase : wasteDisposalReferral "工业单位废弃物" = "按照有关法律法规处理" := by decide

example : wasteDisposalReferral "建筑单位废弃物" = "按照有关法律法规处理" := by decide
example : wasteDisposalReferral "未列举情形" = "不适用" := by decide

/- 原文
第四十七条　本条例自公布之日起施行。
-/

/- 施行日期。原文规定自公布之日起施行，以档案公布日为起点 -/
def reachedCommencement (dateCode : Nat) : Bool :=
  decide (20181212 ≤ dateCode)

theorem commencementBoundary :
    reachedCommencement 20181212 = true ∧ reachedCommencement 20181211 = false := by decide

example : reachedCommencement 20181212 = true := by decide
example : reachedCommencement 20181211 = false := by decide

end LocalLaw.«云南省».«临沧市».«临沧市城乡清洁条例»
