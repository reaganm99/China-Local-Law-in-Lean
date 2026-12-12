import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第七条（节选）　本市建立南京历史文化名城保护资金多渠道筹集机制，资金来源包括：（一）市、区人民政府和江北新区管理机构财政预算安排的保护利用资金、奖补资金；（二）合理利用南京历史文化名城保护对象中的国有建筑的收益；
列举前两项归类核对
-/
def check_9c6f3c48c5e0_7 : Rule :=
  ⟨"本市建立南京历史文化名城保护资金多渠道筹集机制，资金来源包括", .member, "市、区人民政府和江北新区管理机构财政预算安排的保护利用资金、奖补资金", "合理利用南京历史文化名城保护对象中的国有建筑的收益"⟩
theorem rule_9c6f3c48c5e0_7 (e : Evidence) (i : Position) :
    review check_9c6f3c48c5e0_7 e i = .listed ↔
    e.applies check_9c6f3c48c5e0_7 i (words check_9c6f3c48c5e0_7 i) = .yes ∧
    e.fact check_9c6f3c48c5e0_7 i (words check_9c6f3c48c5e0_7 i) = .yes :=
  positive_iff check_9c6f3c48c5e0_7 e i
example : tests check_9c6f3c48c5e0_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第十一条（节选）　审查计划草案的主要内容：（一）计划编制的指导思想是否符合有关法律、法规和国家的方针、政策，是否反映了本市经济生活和社会发展的实际要求；（二）计划安排的主要目标和指标是否符合已经确定的指导思想；
列举前两项归类核对
-/
def check_553514854e2c_11 : Rule :=
  ⟨"审查计划草案的主要内容", .member, "计划编制的指导思想是否符合有关法律、法规和国家的方针、政策，是否反映了本市经济生活和社会发展的实际要求", "计划安排的主要目标和指标是否符合已经确定的指导思想"⟩
theorem rule_553514854e2c_11 (e : Evidence) (i : Position) :
    review check_553514854e2c_11 e i = .listed ↔
    e.applies check_553514854e2c_11 i (words check_553514854e2c_11 i) = .yes ∧
    e.fact check_553514854e2c_11 i (words check_553514854e2c_11 i) = .yes :=
  positive_iff check_553514854e2c_11 e i
example : tests check_553514854e2c_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第十二条（节选）　审查预算草案的主要内容：（一）预算编制的指导思想是否符合国家的方针、政策，是否反映了本市经济生活和社会发展的实际要求；（二）预算编制是否符合《中华人民共和国预算法》和有关法律、法规的要求，是否体现了量入为出、收支平衡的原则；
列举前两项归类核对
-/
def check_553514854e2c_12 : Rule :=
  ⟨"审查预算草案的主要内容", .member, "预算编制的指导思想是否符合国家的方针、政策，是否反映了本市经济生活和社会发展的实际要求", "预算编制是否符合《中华人民共和国预算法》和有关法律、法规的要求，是否体现了量入为出、收支平衡的原则"⟩
theorem rule_553514854e2c_12 (e : Evidence) (i : Position) :
    review check_553514854e2c_12 e i = .listed ↔
    e.applies check_553514854e2c_12 i (words check_553514854e2c_12 i) = .yes ∧
    e.fact check_553514854e2c_12 i (words check_553514854e2c_12 i) = .yes :=
  positive_iff check_553514854e2c_12 e i
example : tests check_553514854e2c_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文节选
第七条（节选）　议案或者报告，主要包括以下内容：（一）该重大事项的基本情况和需要解决的问题；（二）与该重大事项有关的法律、法规、规章、政策的规定；
列举前两项归类核对
-/
def check_e6828a162da1_7 : Rule :=
  ⟨"议案或者报告，主要包括以下内容", .member, "该重大事项的基本情况和需要解决的问题", "与该重大事项有关的法律、法规、规章、政策的规定"⟩
theorem rule_e6828a162da1_7 (e : Evidence) (i : Position) :
    review check_e6828a162da1_7 e i = .listed ↔
    e.applies check_e6828a162da1_7 i (words check_e6828a162da1_7 i) = .yes ∧
    e.fact check_e6828a162da1_7 i (words check_e6828a162da1_7 i) = .yes :=
  positive_iff check_e6828a162da1_7 e i
example : tests check_e6828a162da1_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第四条（节选）　本条例所称地名包括：（一）山、河、湖、泉、岛、洲等自然地理实体名称；（二）县、区、镇、街道、建制村等名称；
列举前两项归类核对
-/
def check_607306b04582_4 : Rule :=
  ⟨"本条例所称地名包括", .member, "山、河、湖、泉、岛、洲等自然地理实体名称", "县、区、镇、街道、建制村等名称"⟩
theorem rule_607306b04582_4 (e : Evidence) (i : Position) :
    review check_607306b04582_4 e i = .listed ↔
    e.applies check_607306b04582_4 i (words check_607306b04582_4 i) = .yes ∧
    e.fact check_607306b04582_4 i (words check_607306b04582_4 i) = .yes :=
  positive_iff check_607306b04582_4 e i
example : tests check_607306b04582_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第十条（节选）　消防救援机构应当履行下列消防工作职责：（一）定期分析本行政区域消防安全形势，向本级人民政府或者有关部门提出改进消防工作的建议和意见；（二）负责所属国家综合性消防救援队伍建设、管理和指挥调度；
列举前两项分别核对
-/
def check_46663b52e1c9_10 : Rule :=
  ⟨"消防救援机构应当履行下列消防工作职责", .must, "定期分析本行政区域消防安全形势，向本级人民政府或者有关部门提出改进消防工作的建议和意见", "负责所属国家综合性消防救援队伍建设、管理和指挥调度"⟩
theorem rule_46663b52e1c9_10 (e : Evidence) (i : Position) :
    review check_46663b52e1c9_10 e i = .fulfilled ↔
    e.applies check_46663b52e1c9_10 i (words check_46663b52e1c9_10 i) = .yes ∧
    e.fact check_46663b52e1c9_10 i (words check_46663b52e1c9_10 i) = .yes :=
  positive_iff check_46663b52e1c9_10 e i
example : tests check_46663b52e1c9_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第二十二条（节选）　自然人、法人和非法人组织的良好信息包括下列内容：（一）国家机关、法律法规授权具有管理公共事务职能的组织等授予的表彰奖励等信息；（二）志愿服务、慈善捐赠、见义勇为等信息；
列举前两项归类核对
-/
def check_515e0fb155dc_22 : Rule :=
  ⟨"自然人、法人和非法人组织的良好信息包括下列内容", .member, "国家机关、法律法规授权具有管理公共事务职能的组织等授予的表彰奖励等信息", "志愿服务、慈善捐赠、见义勇为等信息"⟩
theorem rule_515e0fb155dc_22 (e : Evidence) (i : Position) :
    review check_515e0fb155dc_22 e i = .listed ↔
    e.applies check_515e0fb155dc_22 i (words check_515e0fb155dc_22 i) = .yes ∧
    e.fact check_515e0fb155dc_22 i (words check_515e0fb155dc_22 i) = .yes :=
  positive_iff check_515e0fb155dc_22 e i
example : tests check_515e0fb155dc_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第二十四条（节选）　自然人、法人和非法人组织的其他信息包括下列内容：（一）信用承诺以及履行承诺信息；（二）监督检查、抽查、约谈等信用监管信息；
列举前两项归类核对
-/
def check_515e0fb155dc_24 : Rule :=
  ⟨"自然人、法人和非法人组织的其他信息包括下列内容", .member, "信用承诺以及履行承诺信息", "监督检查、抽查、约谈等信用监管信息"⟩
theorem rule_515e0fb155dc_24 (e : Evidence) (i : Position) :
    review check_515e0fb155dc_24 e i = .listed ↔
    e.applies check_515e0fb155dc_24 i (words check_515e0fb155dc_24 i) = .yes ∧
    e.fact check_515e0fb155dc_24 i (words check_515e0fb155dc_24 i) = .yes :=
  positive_iff check_515e0fb155dc_24 e i
example : tests check_515e0fb155dc_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995
原文节选
第七条（节选）　科协的主要职责是：（一）对地方科学技术事业和国民经济与社会发展计划、重大建设项目、科学技术政策与法规的制定与实施，开展科学论证和技术咨询，提出意见和建议；（二）接受人民政府及其有关部门的委托，组织、推荐科学技术工作者参与或者承担科学技术项目评估、成果鉴定和有关技术标准制定等；
列举前两项归类核对
-/
def check_eadd4a8c392f_7 : Rule :=
  ⟨"科协的主要职责是", .member, "对地方科学技术事业和国民经济与社会发展计划、重大建设项目、科学技术政策与法规的制定与实施，开展科学论证和技术咨询，提出意见和建议", "接受人民政府及其有关部门的委托，组织、推荐科学技术工作者参与或者承担科学技术项目评估、成果鉴定和有关技术标准制定等"⟩
theorem rule_eadd4a8c392f_7 (e : Evidence) (i : Position) :
    review check_eadd4a8c392f_7 e i = .listed ↔
    e.applies check_eadd4a8c392f_7 i (words check_eadd4a8c392f_7 i) = .yes ∧
    e.fact check_eadd4a8c392f_7 i (words check_eadd4a8c392f_7 i) = .yes :=
  positive_iff check_eadd4a8c392f_7 e i
example : tests check_eadd4a8c392f_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第四十五条（节选）　管廊管理单位是管廊维护、运营管理的责任主体，履行下列义务：（一）建立健全维护管理制度，配备相应的专业技术人员，落实安全保障措施；（二）养护和维修管廊本体及共用设施设备，建立工程维修档案，保证设备正常运转；
列举前两项归类核对
-/
def check_6713cf1183f8_45 : Rule :=
  ⟨"管廊管理单位是管廊维护、运营管理的责任主体，履行下列义务", .member, "建立健全维护管理制度，配备相应的专业技术人员，落实安全保障措施", "养护和维修管廊本体及共用设施设备，建立工程维修档案，保证设备正常运转"⟩
theorem rule_6713cf1183f8_45 (e : Evidence) (i : Position) :
    review check_6713cf1183f8_45 e i = .listed ↔
    e.applies check_6713cf1183f8_45 i (words check_6713cf1183f8_45 i) = .yes ∧
    e.fact check_6713cf1183f8_45 i (words check_6713cf1183f8_45 i) = .yes :=
  positive_iff check_6713cf1183f8_45 e i
example : tests check_6713cf1183f8_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第十二条（节选）　长江岸线保护区包括以下范围：（一）饮用水水源一级保护区内的岸线；（二）南京长江江豚省级自然保护区核心区内的岸线；
列举前两项归类核对
-/
def check_44474dc3f795_12 : Rule :=
  ⟨"长江岸线保护区包括以下范围", .member, "饮用水水源一级保护区内的岸线", "南京长江江豚省级自然保护区核心区内的岸线"⟩
theorem rule_44474dc3f795_12 (e : Evidence) (i : Position) :
    review check_44474dc3f795_12 e i = .listed ↔
    e.applies check_44474dc3f795_12 i (words check_44474dc3f795_12 i) = .yes ∧
    e.fact check_44474dc3f795_12 i (words check_44474dc3f795_12 i) = .yes :=
  positive_iff check_44474dc3f795_12 e i
example : tests check_44474dc3f795_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第十四条（节选）　长江岸线保留区包括以下范围：（一）饮用水水源二级保护区内的岸线；（二）南京长江江豚省级自然保护区缓冲区、部分实验区内的岸线；
列举前两项归类核对
-/
def check_44474dc3f795_14 : Rule :=
  ⟨"长江岸线保留区包括以下范围", .member, "饮用水水源二级保护区内的岸线", "南京长江江豚省级自然保护区缓冲区、部分实验区内的岸线"⟩
theorem rule_44474dc3f795_14 (e : Evidence) (i : Position) :
    review check_44474dc3f795_14 e i = .listed ↔
    e.applies check_44474dc3f795_14 i (words check_44474dc3f795_14 i) = .yes ∧
    e.fact check_44474dc3f795_14 i (words check_44474dc3f795_14 i) = .yes :=
  positive_iff check_44474dc3f795_14 e i
example : tests check_44474dc3f795_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第十七条（节选）　长江岸线控制利用区包括以下范围：（一）可能对防洪安全、供水安全、航道稳定等带来不利影响，需要控制开发利用强度的岸线；（二）重要险工险段、重要涉水工程及设施、河势变化敏感区、地质灾害易发区内需要控制开发利用方式的岸线；
列举前两项归类核对
-/
def check_44474dc3f795_17 : Rule :=
  ⟨"长江岸线控制利用区包括以下范围", .member, "可能对防洪安全、供水安全、航道稳定等带来不利影响，需要控制开发利用强度的岸线", "重要险工险段、重要涉水工程及设施、河势变化敏感区、地质灾害易发区内需要控制开发利用方式的岸线"⟩
theorem rule_44474dc3f795_17 (e : Evidence) (i : Position) :
    review check_44474dc3f795_17 e i = .listed ↔
    e.applies check_44474dc3f795_17 i (words check_44474dc3f795_17 i) = .yes ∧
    e.fact check_44474dc3f795_17 i (words check_44474dc3f795_17 i) = .yes :=
  positive_iff check_44474dc3f795_17 e i
example : tests check_44474dc3f795_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
