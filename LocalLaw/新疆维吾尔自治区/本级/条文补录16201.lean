import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第七条（节选）　发展改革、财政、国有资产监督管理、工业和信息化、科学技术、教育、商务、公安、司法行政、人力资源和社会保障、税务、金融监督管理、人民银行等有关部门按照各自职责，做好专利促进和保护的相关工作。
分句明示机构与承办事项
-/
def check_eed0a35e25bf_7 : Rule :=
  ⟨"发展改革、财政、国有资产监督管理、工业和信息化、科学技术、教育、商务、公安、司法行政、人力资源和社会保障、税务、金融监督管理、人民银行等有关部门", "按照各自职责，做好专利促进和保护的相关工作", .responsible⟩
theorem rule_eed0a35e25bf_7 (e : Evidence) :
    review check_eed0a35e25bf_7 e = finding check_eed0a35e25bf_7.role true ↔ e.sameCase = true ∧
    e.identity check_eed0a35e25bf_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eed0a35e25bf_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eed0a35e25bf_7.office check_eed0a35e25bf_7.remit = .yes :=
  seen_iff check_eed0a35e25bf_7 e
example : tests check_eed0a35e25bf_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第六条（节选）　县级以上人民政府中医药主管部门负责本行政区域内中医药管理工作。
分句明示机构与承办事项
-/
def check_731d4972a73f_6 : Rule :=
  ⟨"县级以上人民政府中医药主管部门", "负责本行政区域内中医药管理工作", .responsible⟩
theorem rule_731d4972a73f_6 (e : Evidence) :
    review check_731d4972a73f_6 e = finding check_731d4972a73f_6.role true ↔ e.sameCase = true ∧
    e.identity check_731d4972a73f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_731d4972a73f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_731d4972a73f_6.office check_731d4972a73f_6.remit = .yes :=
  seen_iff check_731d4972a73f_6 e
example : tests check_731d4972a73f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第五十条（节选）　司法鉴定机构依法减收或者免收法律援助案件受援人的司法鉴定费用。
分句明示机构与承办事项
-/
def check_4a59f2d6ac94_50 : Rule :=
  ⟨"司法鉴定机构", "依法减收或者免收法律援助案件受援人的司法鉴定费用", .responsible⟩
theorem rule_4a59f2d6ac94_50 (e : Evidence) :
    review check_4a59f2d6ac94_50 e = finding check_4a59f2d6ac94_50.role true ↔ e.sameCase = true ∧
    e.identity check_4a59f2d6ac94_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4a59f2d6ac94_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4a59f2d6ac94_50.office check_4a59f2d6ac94_50.remit = .yes :=
  seen_iff check_4a59f2d6ac94_50 e
example : tests check_4a59f2d6ac94_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第三条（节选）　农产品质量安全工作实行政府统一领导，分级、分部门负责的体制；
分句明示机构与承办事项
-/
def check_45f2a7fda67e_3 : Rule :=
  ⟨"农产品质量安全工作实行政府", "统一领导，分级、分部门负责的体制", .responsible⟩
theorem rule_45f2a7fda67e_3 (e : Evidence) :
    review check_45f2a7fda67e_3 e = finding check_45f2a7fda67e_3.role true ↔ e.sameCase = true ∧
    e.identity check_45f2a7fda67e_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_45f2a7fda67e_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_45f2a7fda67e_3.office check_45f2a7fda67e_3.remit = .yes :=
  seen_iff check_45f2a7fda67e_3 e
example : tests check_45f2a7fda67e_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71299d472d50
原文节选
第三条（节选）　公安、民政、劳动和社会保障、教育、建设等部门按照各自职责，负责有关的归侨、侨眷权益保护工作。
分句明示机构与承办事项
-/
def check_cd8a871ed4fa_3 : Rule :=
  ⟨"公安、民政、劳动和社会保障、教育、建设等部门", "按照各自职责，负责有关的归侨、侨眷权益保护工作", .responsible⟩
theorem rule_cd8a871ed4fa_3 (e : Evidence) :
    review check_cd8a871ed4fa_3 e = finding check_cd8a871ed4fa_3.role true ↔ e.sameCase = true ∧
    e.identity check_cd8a871ed4fa_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cd8a871ed4fa_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cd8a871ed4fa_3.office check_cd8a871ed4fa_3.remit = .yes :=
  seen_iff check_cd8a871ed4fa_3 e
example : tests check_cd8a871ed4fa_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6df3188f61bd
原文节选
第五条（节选）　县级以上人民政府林业草原、渔业主管部门分别主管本行政区域内陆生和水生野生动物的保护工作。
分句明示机构与承办事项
-/
def check_305ee87dcfeb_5 : Rule :=
  ⟨"县级以上人民政府林业草原、渔业主管部门", "分别主管本行政区域内陆生和水生野生动物的保护工作", .responsible⟩
theorem rule_305ee87dcfeb_5 (e : Evidence) :
    review check_305ee87dcfeb_5 e = finding check_305ee87dcfeb_5.role true ↔ e.sameCase = true ∧
    e.identity check_305ee87dcfeb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_305ee87dcfeb_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_305ee87dcfeb_5.office check_305ee87dcfeb_5.remit = .yes :=
  seen_iff check_305ee87dcfeb_5 e
example : tests check_305ee87dcfeb_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第二十条（节选）　总承包单位按照总承包合同的约定对发包单位负责；
分句明示机构与承办事项
-/
def check_3ed6fe051900_20 : Rule :=
  ⟨"总承包单位", "按照总承包合同的约定对发包单位负责", .responsible⟩
theorem rule_3ed6fe051900_20 (e : Evidence) :
    review check_3ed6fe051900_20 e = finding check_3ed6fe051900_20.role true ↔ e.sameCase = true ∧
    e.identity check_3ed6fe051900_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3ed6fe051900_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3ed6fe051900_20.office check_3ed6fe051900_20.remit = .yes :=
  seen_iff check_3ed6fe051900_20 e
example : tests check_3ed6fe051900_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第四十三条（节选）　县级以上人民政府标准化行政主管部门以及有关行政主管部门依法对本行政区域内标准的制定进行指导和监督，对标准的实施进行监督检查，对标准化服务机构和人员进行规范引导；
分句明示机构与承办事项
-/
def check_6faa9a96f8e2_43 : Rule :=
  ⟨"县级以上人民政府标准化行政主管部门以及有关行政主管部门", "依法对本行政区域内标准的制定进行指导和监督，对标准的实施进行监督检查，对标准化服务机构和人员进行规范引导", .responsible⟩
theorem rule_6faa9a96f8e2_43 (e : Evidence) :
    review check_6faa9a96f8e2_43 e = finding check_6faa9a96f8e2_43.role true ↔ e.sameCase = true ∧
    e.identity check_6faa9a96f8e2_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6faa9a96f8e2_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6faa9a96f8e2_43.office check_6faa9a96f8e2_43.remit = .yes :=
  seen_iff check_6faa9a96f8e2_43 e
example : tests check_6faa9a96f8e2_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第四条（节选）　县级以上人民政府民族事务主管部门负责本行政区域内清真食品的监督管理工作。
分句明示机构与承办事项
-/
def check_570a15be391c_4 : Rule :=
  ⟨"县级以上人民政府民族事务主管部门", "负责本行政区域内清真食品的监督管理工作", .responsible⟩
theorem rule_570a15be391c_4 (e : Evidence) :
    review check_570a15be391c_4 e = finding check_570a15be391c_4.role true ↔ e.sameCase = true ∧
    e.identity check_570a15be391c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_570a15be391c_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_570a15be391c_4.office check_570a15be391c_4.remit = .yes :=
  seen_iff check_570a15be391c_4 e
example : tests check_570a15be391c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第四条（节选）　发展和改革、住房和城乡建设、公安、自然资源、交通运输、国家安全、海关和网信等有关部门按照职责分工，做好促进邮政业发展的相关工作。
分句明示机构与承办事项
-/
def check_2a37d639f7de_4 : Rule :=
  ⟨"发展和改革、住房和城乡建设、公安、自然资源、交通运输、国家安全、海关和网信等有关部门", "按照职责分工，做好促进邮政业发展的相关工作", .responsible⟩
theorem rule_2a37d639f7de_4 (e : Evidence) :
    review check_2a37d639f7de_4 e = finding check_2a37d639f7de_4.role true ↔ e.sameCase = true ∧
    e.identity check_2a37d639f7de_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2a37d639f7de_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2a37d639f7de_4.office check_2a37d639f7de_4.remit = .yes :=
  seen_iff check_2a37d639f7de_4 e
example : tests check_2a37d639f7de_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第三十九条（节选）　中哈合作中心设立中哈霍尔果斯国际边境合作中心管理委员会（以下简称中哈合作中心管委会），对中哈合作中心中方区和中方配套区实行管理。
分句明示机构与承办事项
-/
def check_8dbf4e1cf7ea_39 : Rule :=
  ⟨"中哈合作中心", "设立中哈霍尔果斯国际边境合作中心管理委员会（以下简称中哈合作中心管委会），对中哈合作中心中方区和中方配套区实行管理", .responsible⟩
theorem rule_8dbf4e1cf7ea_39 (e : Evidence) :
    review check_8dbf4e1cf7ea_39 e = finding check_8dbf4e1cf7ea_39.role true ↔ e.sameCase = true ∧
    e.identity check_8dbf4e1cf7ea_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8dbf4e1cf7ea_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8dbf4e1cf7ea_39.office check_8dbf4e1cf7ea_39.remit = .yes :=
  seen_iff check_8dbf4e1cf7ea_39 e
example : tests check_8dbf4e1cf7ea_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
