import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第三十六条（节选）　违反本条例规定，发生影响企业正常经营的重大事件，国有独资企业、国有独资公司以及国有资本控股公司、国有资本参股公司的股东代表未及时报告的，由国有资产监督管理机构予以通报批评；情节严重的，对直接负责的企业管理者或者其他直接责任人依法给予处分。
程度条件与前段情形分开核对
-/
def check_d4ffc7ba2a70_36 : Rule :=
  ⟨"违反本条例规定，发生影响企业正常经营的重大事件，国有独资企业、国有独资公司以及国有资本控股公司、国有资本参股公司的股东代表未及时报告的", "由国有资产监督管理机构予以通报批评", "情节严重的", "对直接负责的企业管理者或者其他直接责任人依法给予处分", .degree⟩
theorem rule_d4ffc7ba2a70_36 (e : Evidence) :
    ((review check_d4ffc7ba2a70_36 e).1 = .refer check_d4ffc7ba2a70_36.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d4ffc7ba2a70_36.first = .yes) ∧
    ((review check_d4ffc7ba2a70_36 e).2 = .refer check_d4ffc7ba2a70_36.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d4ffc7ba2a70_36.second = .yes ∧ additional check_d4ffc7ba2a70_36 e = .yes) :=
  review_iff check_d4ffc7ba2a70_36 e
set_option maxRecDepth 4096 in
example : tests check_d4ffc7ba2a70_36 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第三十条（节选）　对违反本条例规定的行为，法律、法规已规定法律责任的，依照其规定执行；法律、法规未规定法律责任的，依照本条例规定执行。
两处明示条件及对应事项核对
-/
def check_8da92f8a6530_30 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已规定法律责任的", "依照其规定执行", "法律、法规未规定法律责任的", "依照本条例规定执行", .independent⟩
theorem rule_8da92f8a6530_30 (e : Evidence) :
    ((review check_8da92f8a6530_30 e).1 = .refer check_8da92f8a6530_30.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8da92f8a6530_30.first = .yes) ∧
    ((review check_8da92f8a6530_30 e).2 = .refer check_8da92f8a6530_30.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8da92f8a6530_30.second = .yes ∧ additional check_8da92f8a6530_30 e = .yes) :=
  review_iff check_8da92f8a6530_30 e
set_option maxRecDepth 4096 in
example : tests check_8da92f8a6530_30 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第三十一条（节选）　违反本条例第二十六条第一款规定，未经省林业行政主管部门审查同意而占用林地的，占用的林地由有权审批该林地的人民政府责令其限期退回；占用的林地内的林木被伐除的，以滥伐林木行为论处。
两处明示条件及对应事项核对
-/
def check_da28f18c756f_31 : Rule :=
  ⟨"违反本条例第二十六条第一款规定，未经省林业行政主管部门审查同意而占用林地的", "占用的林地由有权审批该林地的人民政府责令其限期退回", "占用的林地内的林木被伐除的", "以滥伐林木行为论处", .independent⟩
theorem rule_da28f18c756f_31 (e : Evidence) :
    ((review check_da28f18c756f_31 e).1 = .refer check_da28f18c756f_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_da28f18c756f_31.first = .yes) ∧
    ((review check_da28f18c756f_31 e).2 = .refer check_da28f18c756f_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_da28f18c756f_31.second = .yes ∧ additional check_da28f18c756f_31 e = .yes) :=
  review_iff check_da28f18c756f_31 e
set_option maxRecDepth 4096 in
example : tests check_da28f18c756f_31 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第五条（节选）　农民集体所有的土地依法属于村农民集体所有的，由村集体经济组织发包；已经分别属于村内两个以上农村集体经济组织的农民集体所有的，由村内各该农村集体经济组织发包。
两处明示条件及对应事项核对
-/
def check_8d42223c7d3d_5 : Rule :=
  ⟨"农民集体所有的土地依法属于村农民集体所有的", "由村集体经济组织发包", "已经分别属于村内两个以上农村集体经济组织的农民集体所有的", "由村内各该农村集体经济组织发包", .independent⟩
theorem rule_8d42223c7d3d_5 (e : Evidence) :
    ((review check_8d42223c7d3d_5 e).1 = .refer check_8d42223c7d3d_5.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8d42223c7d3d_5.first = .yes) ∧
    ((review check_8d42223c7d3d_5 e).2 = .refer check_8d42223c7d3d_5.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_8d42223c7d3d_5.second = .yes ∧ additional check_8d42223c7d3d_5 e = .yes) :=
  review_iff check_8d42223c7d3d_5 e
set_option maxRecDepth 4096 in
example : tests check_8d42223c7d3d_5 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第三十九条（节选）　工会组织合并的，其财产、经费归合并后的工会所有；工会组织撤销的，其清算后剩余的财产、经费由上一级工会处置。
两处明示条件及对应事项核对
-/
def check_b99f33e7e036_39 : Rule :=
  ⟨"工会组织合并的", "其财产、经费归合并后的工会所有", "工会组织撤销的", "其清算后剩余的财产、经费由上一级工会处置", .independent⟩
theorem rule_b99f33e7e036_39 (e : Evidence) :
    ((review check_b99f33e7e036_39 e).1 = .refer check_b99f33e7e036_39.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b99f33e7e036_39.first = .yes) ∧
    ((review check_b99f33e7e036_39 e).2 = .refer check_b99f33e7e036_39.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_b99f33e7e036_39.second = .yes ∧ additional check_b99f33e7e036_39 e = .yes) :=
  review_iff check_b99f33e7e036_39 e
set_option maxRecDepth 4096 in
example : tests check_b99f33e7e036_39 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第二十八条（节选）　工会劳动法律监督员不履行或者不按照规定履行职责的，由同级工会责令改正；情节严重的，取消其工会劳动法律监督员资格，并不得再次担任工会劳动法律监督员。
程度条件与前段情形分开核对
-/
def check_6d6846166020_28 : Rule :=
  ⟨"工会劳动法律监督员不履行或者不按照规定履行职责的", "由同级工会责令改正", "情节严重的", "取消其工会劳动法律监督员资格，并不得再次担任工会劳动法律监督员", .degree⟩
theorem rule_6d6846166020_28 (e : Evidence) :
    ((review check_6d6846166020_28 e).1 = .refer check_6d6846166020_28.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6d6846166020_28.first = .yes) ∧
    ((review check_6d6846166020_28 e).2 = .refer check_6d6846166020_28.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6d6846166020_28.second = .yes ∧ additional check_6d6846166020_28 e = .yes) :=
  review_iff check_6d6846166020_28 e
set_option maxRecDepth 4096 in
example : tests check_6d6846166020_28 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第十六条（节选）　因装卸作业和排放废弃物等影响航道通行的，由当事人负责清除；不能及时清除的，交通运输主管部门可以立即组织清除并依法通知当事人，所需费用由当事人承担。
两处明示条件及对应事项核对
-/
def check_be691cf34257_16 : Rule :=
  ⟨"因装卸作业和排放废弃物等影响航道通行的", "由当事人负责清除", "不能及时清除的", "交通运输主管部门可以立即组织清除并依法通知当事人，所需费用由当事人承担", .independent⟩
theorem rule_be691cf34257_16 (e : Evidence) :
    ((review check_be691cf34257_16 e).1 = .refer check_be691cf34257_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_be691cf34257_16.first = .yes) ∧
    ((review check_be691cf34257_16 e).2 = .refer check_be691cf34257_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_be691cf34257_16.second = .yes ∧ additional check_be691cf34257_16 e = .yes) :=
  review_iff check_be691cf34257_16 e
set_option maxRecDepth 4096 in
example : tests check_be691cf34257_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第六十四条（节选）　违反本条例规定，提名单位或者个人提供虚假数据、材料，协助他人骗取省科学技术奖的，由省人民政府科学技术行政部门给予通报批评；情节严重的，暂停或者取消其提名资格，并对有关责任人员依法给予处分。
程度条件与前段情形分开核对
-/
def check_4b91f803c4ce_64 : Rule :=
  ⟨"违反本条例规定，提名单位或者个人提供虚假数据、材料，协助他人骗取省科学技术奖的", "由省人民政府科学技术行政部门给予通报批评", "情节严重的", "暂停或者取消其提名资格，并对有关责任人员依法给予处分", .degree⟩
theorem rule_4b91f803c4ce_64 (e : Evidence) :
    ((review check_4b91f803c4ce_64 e).1 = .refer check_4b91f803c4ce_64.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4b91f803c4ce_64.first = .yes) ∧
    ((review check_4b91f803c4ce_64 e).2 = .refer check_4b91f803c4ce_64.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4b91f803c4ce_64.second = .yes ∧ additional check_4b91f803c4ce_64 e = .yes) :=
  review_iff check_4b91f803c4ce_64 e
set_option maxRecDepth 4096 in
example : tests check_4b91f803c4ce_64 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第二十九条（节选）　因见义勇为致残的人员，符合残疾人标准的，由残疾人联合会核发残疾人证，享受残疾人优惠待遇；符合《工伤保险条例》或者《伤残抚恤管理办法》规定范围和条件的，享受相关待遇。
两处明示条件及对应事项核对
-/
def check_0e08a8f891a9_29 : Rule :=
  ⟨"因见义勇为致残的人员，符合残疾人标准的", "由残疾人联合会核发残疾人证，享受残疾人优惠待遇", "符合《工伤保险条例》或者《伤残抚恤管理办法》规定范围和条件的", "享受相关待遇", .independent⟩
theorem rule_0e08a8f891a9_29 (e : Evidence) :
    ((review check_0e08a8f891a9_29 e).1 = .refer check_0e08a8f891a9_29.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0e08a8f891a9_29.first = .yes) ∧
    ((review check_0e08a8f891a9_29 e).2 = .refer check_0e08a8f891a9_29.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0e08a8f891a9_29.second = .yes ∧ additional check_0e08a8f891a9_29 e = .yes) :=
  review_iff check_0e08a8f891a9_29 e
set_option maxRecDepth 4096 in
example : tests check_0e08a8f891a9_29 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第二十七条（节选）　经批准在黄河河道管理范围内进行各类工程建设活动，造成黄河防洪兴利工程及其附属设施损坏的，由责任者予以修复或者承担修复费用；影响黄河防洪兴利工程及其附属设施正常运行的，由责任者予以加固、改建或者承担重修费用。
两处明示条件及对应事项核对
-/
def check_538932b88f87_27 : Rule :=
  ⟨"经批准在黄河河道管理范围内进行各类工程建设活动，造成黄河防洪兴利工程及其附属设施损坏的", "由责任者予以修复或者承担修复费用", "影响黄河防洪兴利工程及其附属设施正常运行的", "由责任者予以加固、改建或者承担重修费用", .independent⟩
theorem rule_538932b88f87_27 (e : Evidence) :
    ((review check_538932b88f87_27 e).1 = .refer check_538932b88f87_27.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_538932b88f87_27.first = .yes) ∧
    ((review check_538932b88f87_27 e).2 = .refer check_538932b88f87_27.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_538932b88f87_27.second = .yes ∧ additional check_538932b88f87_27 e = .yes) :=
  review_iff check_538932b88f87_27 e
set_option maxRecDepth 4096 in
example : tests check_538932b88f87_27 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement
