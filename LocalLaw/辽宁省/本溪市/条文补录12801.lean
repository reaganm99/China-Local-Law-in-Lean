import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第十条（节选）　下列房屋由房产行政主管部门直接代为登记并统一管理：（一）由国家、省补助投资或地方财政投资建设的非住宅用房；（二）住宅区内用配套费建造的非住宅用房；（三）经人民法院判决产权归国家所有的房屋；（四）其他归国家所有的房屋。
列举事项的分项归属
-/
def check_20d1ccc376ad_10 : Rule :=
  ⟨"下列房屋由房产行政主管部门直接代为登记并统一管理：", .candidate, ["由国家、省补助投资或地方财政投资建设的非住宅用房", "住宅区内用配套费建造的非住宅用房", "经人民法院判决产权归国家所有的房屋", "其他归国家所有的房屋"]⟩
theorem rule_20d1ccc376ad_10 (e : Evidence) :
    confirmed check_20d1ccc376ad_10 e = true ↔ e.sameCase = true ∧ e.common check_20d1ccc376ad_10.head = .yes ∧
      (∃ s ∈ check_20d1ccc376ad_10.items, matched check_20d1ccc376ad_10 e s = true) ∧
      (requiresAll check_20d1ccc376ad_10.mode = true → ∀ s ∈ check_20d1ccc376ad_10.items, accounted check_20d1ccc376ad_10 e s = true) :=
  confirmed_iff check_20d1ccc376ad_10 e
set_option maxRecDepth 4096 in
example : tests check_20d1ccc376ad_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市枫树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaf01490a8d
原文节选
第十一条（节选）　重点保护区内重点整治下列行为：（一）盗伐、盗挖、滥伐、滥挖枫树的；（二）剥皮、掘根、折枝等损坏枫树的；（三）其他危害枫树生长和损害枫树的行为。
列举事项的分项归属
-/
def check_3a9ad7149e42_11 : Rule :=
  ⟨"重点保护区内重点整治下列行为：", .candidate, ["盗伐、盗挖、滥伐、滥挖枫树的", "剥皮、掘根、折枝等损坏枫树的", "其他危害枫树生长和损害枫树的行为"]⟩
theorem rule_3a9ad7149e42_11 (e : Evidence) :
    confirmed check_3a9ad7149e42_11 e = true ↔ e.sameCase = true ∧ e.common check_3a9ad7149e42_11.head = .yes ∧
      (∃ s ∈ check_3a9ad7149e42_11.items, matched check_3a9ad7149e42_11 e s = true) ∧
      (requiresAll check_3a9ad7149e42_11.mode = true → ∀ s ∈ check_3a9ad7149e42_11.items, accounted check_3a9ad7149e42_11 e s = true) :=
  confirmed_iff check_3a9ad7149e42_11 e
set_option maxRecDepth 4096 in
example : tests check_3a9ad7149e42_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文节选
第四条（节选）　法治宣传教育的主要任务是：（一）学习宣传习近平法治思想，引导全社会坚定不移走中国特色社会主义法治道路；（二）宣传以宪法为核心的中国特色社会主义法律体系，普及宪法以及法律、法规基本知识；（三）弘扬社会主义法治精神，营造和培养自觉尊法学法守法用法的法治氛围和法治习惯；（四）建设社会主义法治文化，传承中华优秀传统法律文化，弘扬社会主义核心价值观和中华民族传统美德；（五）宣传立法、执法、司法、守法等法治实践及其成果，推进法治宣传教育与依法治理相融合，提升社会治理法治化水平。
职责清单中适用项目的记录
-/
def check_8e2d0f0f9375_4 : Rule :=
  ⟨"法治宣传教育的主要任务是：", .role, ["学习宣传习近平法治思想，引导全社会坚定不移走中国特色社会主义法治道路", "宣传以宪法为核心的中国特色社会主义法律体系，普及宪法以及法律、法规基本知识", "弘扬社会主义法治精神，营造和培养自觉尊法学法守法用法的法治氛围和法治习惯", "建设社会主义法治文化，传承中华优秀传统法律文化，弘扬社会主义核心价值观和中华民族传统美德", "宣传立法、执法、司法、守法等法治实践及其成果，推进法治宣传教育与依法治理相融合，提升社会治理法治化水平"]⟩
theorem rule_8e2d0f0f9375_4 (e : Evidence) :
    confirmed check_8e2d0f0f9375_4 e = true ↔ e.sameCase = true ∧ e.common check_8e2d0f0f9375_4.head = .yes ∧
      (∃ s ∈ check_8e2d0f0f9375_4.items, matched check_8e2d0f0f9375_4 e s = true) ∧
      (requiresAll check_8e2d0f0f9375_4.mode = true → ∀ s ∈ check_8e2d0f0f9375_4.items, accounted check_8e2d0f0f9375_4 e s = true) :=
  confirmed_iff check_8e2d0f0f9375_4 e
set_option maxRecDepth 4096 in
example : tests check_8e2d0f0f9375_4 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第二十三条（节选）　下列事项由业主大会决定：（一）选举业主委员会，更换业主委员会成员；（二）制定、修改管理规约和业主大会议事规则；（三）选聘、解聘物业服务企业或者其他管理人；（四）改变和撤销业主委员会的不适当决定；（五）依法决定专项维修资金的筹集、使用和管理事项；（六）改建、重建建筑物及其附属设施；（七）有关共有和共同管理权利的其他重大事项。
列举事项的分项归属
-/
def check_aebbb4524b01_23 : Rule :=
  ⟨"下列事项由业主大会决定：", .candidate, ["选举业主委员会，更换业主委员会成员", "制定、修改管理规约和业主大会议事规则", "选聘、解聘物业服务企业或者其他管理人", "改变和撤销业主委员会的不适当决定", "依法决定专项维修资金的筹集、使用和管理事项", "改建、重建建筑物及其附属设施", "有关共有和共同管理权利的其他重大事项"]⟩
theorem rule_aebbb4524b01_23 (e : Evidence) :
    confirmed check_aebbb4524b01_23 e = true ↔ e.sameCase = true ∧ e.common check_aebbb4524b01_23.head = .yes ∧
      (∃ s ∈ check_aebbb4524b01_23.items, matched check_aebbb4524b01_23 e s = true) ∧
      (requiresAll check_aebbb4524b01_23.mode = true → ∀ s ∈ check_aebbb4524b01_23.items, accounted check_aebbb4524b01_23 e s = true) :=
  confirmed_iff check_aebbb4524b01_23 e
set_option maxRecDepth 4096 in
example : tests check_aebbb4524b01_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第三十五条（节选）　下列项目，经自治县、区物业行政主管部门批准，可以采取协议方式选聘物业服务企业及其他管理人：（一）投标截止之日，投标人少于3个的；（二）建筑面积在5万平方米（含5万）以内的多层住宅物业；（三）建筑面积在3万平方米（含3万）以内的高层住宅物业或者非住宅类物业项目；（四）棚户区、沉陷区改造项目或者改造后的老旧住宅区项目、弃管物业项目；（五）市、自治县、区人民政府规定的其他项目。
列举事项的分项归属
-/
def check_aebbb4524b01_35 : Rule :=
  ⟨"下列项目，经自治县、区物业行政主管部门批准，可以采取协议方式选聘物业服务企业及其他管理人：", .candidate, ["投标截止之日，投标人少于3个的", "建筑面积在5万平方米（含5万）以内的多层住宅物业", "建筑面积在3万平方米（含3万）以内的高层住宅物业或者非住宅类物业项目", "棚户区、沉陷区改造项目或者改造后的老旧住宅区项目、弃管物业项目", "市、自治县、区人民政府规定的其他项目"]⟩
theorem rule_aebbb4524b01_35 (e : Evidence) :
    confirmed check_aebbb4524b01_35 e = true ↔ e.sameCase = true ∧ e.common check_aebbb4524b01_35.head = .yes ∧
      (∃ s ∈ check_aebbb4524b01_35.items, matched check_aebbb4524b01_35 e s = true) ∧
      (requiresAll check_aebbb4524b01_35.mode = true → ∀ s ∈ check_aebbb4524b01_35.items, accounted check_aebbb4524b01_35 e s = true) :=
  confirmed_iff check_aebbb4524b01_35 e
set_option maxRecDepth 4096 in
example : tests check_aebbb4524b01_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
