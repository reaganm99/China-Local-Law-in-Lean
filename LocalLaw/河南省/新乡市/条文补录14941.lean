import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文节选
第二十条（节选）　新乡高新技术产业开发区、新乡经济技术开发区和新乡市平原城乡一体化示范区管理委员会根据新乡市人民政府的授权，依照本条例做好辖区内建筑垃圾管理工作。
明示公共机构与工作事项核对
-/
def check_fc7c392e9bd1_20 : Rule :=
  ⟨"新乡高新技术产业开发区、新乡经济技术开发区和新乡市平原城乡一体化示范区管理委员会", "根据新乡市人民政府的授权，依照本条例做好辖区内建筑垃圾管理工作", .responsible⟩
theorem rule_fc7c392e9bd1_20 (e : Evidence) :
    review check_fc7c392e9bd1_20 e = finding check_fc7c392e9bd1_20.role true ↔ e.sameCase = true ∧
    e.identity check_fc7c392e9bd1_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fc7c392e9bd1_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fc7c392e9bd1_20.office check_fc7c392e9bd1_20.remit = .yes :=
  seen_iff check_fc7c392e9bd1_20 e
example : tests check_fc7c392e9bd1_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第三十七条（节选）　新乡高新技术产业开发区、新乡经济技术开发区、新乡市平原城乡一体化示范区管理委员会根据新乡市人民政府授权，依照本条例做好户外广告设置管理工作。
明示公共机构与工作事项核对
-/
def check_fc66f68e80e6_37 : Rule :=
  ⟨"新乡高新技术产业开发区、新乡经济技术开发区、新乡市平原城乡一体化示范区管理委员会", "根据新乡市人民政府授权，依照本条例做好户外广告设置管理工作", .responsible⟩
theorem rule_fc66f68e80e6_37 (e : Evidence) :
    review check_fc66f68e80e6_37 e = finding check_fc66f68e80e6_37.role true ↔ e.sameCase = true ∧
    e.identity check_fc66f68e80e6_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fc66f68e80e6_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fc66f68e80e6_37.office check_fc66f68e80e6_37.remit = .yes :=
  seen_iff check_fc66f68e80e6_37 e
example : tests check_fc66f68e80e6_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第三十七条（节选）　新乡市平原城乡一体化示范区、新乡高新技术产业开发区、新乡经济技术开发区管理委员会根据新乡市人民政府的授权，依照本条例做好辖区内政务服务工作。
明示公共机构与工作事项核对
-/
def check_2ddb49be5c22_37 : Rule :=
  ⟨"新乡市平原城乡一体化示范区、新乡高新技术产业开发区、新乡经济技术开发区管理委员会", "根据新乡市人民政府的授权，依照本条例做好辖区内政务服务工作", .responsible⟩
theorem rule_2ddb49be5c22_37 (e : Evidence) :
    review check_2ddb49be5c22_37 e = finding check_2ddb49be5c22_37.role true ↔ e.sameCase = true ∧
    e.identity check_2ddb49be5c22_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ddb49be5c22_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ddb49be5c22_37.office check_2ddb49be5c22_37.remit = .yes :=
  seen_iff check_2ddb49be5c22_37 e
example : tests check_2ddb49be5c22_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第二十七条（节选）　新乡高新技术产业开发区、新乡经济技术开发区、新乡市平原城乡一体化示范区管理委员会根据新乡市人民政府授权，依照本条例做好文明行为促进工作。
明示公共机构与工作事项核对
-/
def check_7455332e5ef5_27 : Rule :=
  ⟨"新乡高新技术产业开发区、新乡经济技术开发区、新乡市平原城乡一体化示范区管理委员会", "根据新乡市人民政府授权，依照本条例做好文明行为促进工作", .responsible⟩
theorem rule_7455332e5ef5_27 (e : Evidence) :
    review check_7455332e5ef5_27 e = finding check_7455332e5ef5_27.role true ↔ e.sameCase = true ∧
    e.identity check_7455332e5ef5_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7455332e5ef5_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7455332e5ef5_27.office check_7455332e5ef5_27.remit = .yes :=
  seen_iff check_7455332e5ef5_27 e
example : tests check_7455332e5ef5_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第四十三条（节选）　新乡高新技术产业开发区、新乡经济技术开发区和新乡市平原城乡一体化示范区管理委员会根据新乡市人民政府的授权，依照本条例做好辖区内河道保护与管理工作。
明示公共机构与工作事项核对
-/
def check_1804721f0bae_43 : Rule :=
  ⟨"新乡高新技术产业开发区、新乡经济技术开发区和新乡市平原城乡一体化示范区管理委员会", "根据新乡市人民政府的授权，依照本条例做好辖区内河道保护与管理工作", .responsible⟩
theorem rule_1804721f0bae_43 (e : Evidence) :
    review check_1804721f0bae_43 e = finding check_1804721f0bae_43.role true ↔ e.sameCase = true ∧
    e.identity check_1804721f0bae_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1804721f0bae_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1804721f0bae_43.office check_1804721f0bae_43.remit = .yes :=
  seen_iff check_1804721f0bae_43 e
example : tests check_1804721f0bae_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
