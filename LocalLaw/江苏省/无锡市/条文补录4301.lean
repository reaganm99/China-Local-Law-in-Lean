import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第十三条（节选）　行业协会可以行使下列职能：（一）制订并组织实施本行业的行规行约，建立行业自律机制；（二）组织市场拓展，发布市场信息，推介行业产品或者服务，开展行业培训，提供咨询服务；（三）向有关国家机关反映涉及行业利益的事项，提出经济政策和立法等方面的意见和建议；（四）代表行业内相关经济组织提出反倾销调查、反补贴调查或者采取保障措施的申请，参与反倾销的应诉活动；（五）协调会员之间、会员与非会员之间、会员与消费者之间涉及经营活动的争议，以及本行业协会与其他行业协会或者经济组织的相关事宜；（六）对违反行业协会章程或者行规行约、损害行业整体利益的会员，采取相应的行业自律措施；（七）根据会员的要求，参与制定或者修订行业内企业的产品、技术、质量等标准，组织推进行业标准的实施；（八）在政府价格主管部门的指导下，加强价格自律，监督行业内产品价格或者服务价格，维护行业公平竞争；（九）根据法律、法规授权或者政府工作部门委托，开展行业信息发布、行业准入资格资质审核、出具公信证明以及发布产业损害预警等工作；（十）法律、法规授权或者政府工作部门委托，以及章程规定的其他职能。
逐项权限核对
-/
def check_67a330f6da48_13 : Rule := ⟨.option, "行业协会可以行使下列职能：", ["制订并组织实施本行业的行规行约，建立行业自律机制", "组织市场拓展，发布市场信息，推介行业产品或者服务，开展行业培训，提供咨询服务", "向有关国家机关反映涉及行业利益的事项，提出经济政策和立法等方面的意见和建议", "代表行业内相关经济组织提出反倾销调查、反补贴调查或者采取保障措施的申请，参与反倾销的应诉活动", "协调会员之间、会员与非会员之间、会员与消费者之间涉及经营活动的争议，以及本行业协会与其他行业协会或者经济组织的相关事宜", "对违反行业协会章程或者行规行约、损害行业整体利益的会员，采取相应的行业自律措施", "根据会员的要求，参与制定或者修订行业内企业的产品、技术、质量等标准，组织推进行业标准的实施", "在政府价格主管部门的指导下，加强价格自律，监督行业内产品价格或者服务价格，维护行业公平竞争", "根据法律、法规授权或者政府工作部门委托，开展行业信息发布、行业准入资格资质审核、出具公信证明以及发布产业损害预警等工作", "法律、法规授权或者政府工作部门委托，以及章程规定的其他职能"]⟩
theorem rule_67a330f6da48_13 (e : Evidence) (k : Nat) (s : String) (h : check_67a330f6da48_13.items[k]? = some s) :
    (review check_67a330f6da48_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_67a330f6da48_13 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_67a330f6da48_13 e k s h, applicable check_67a330f6da48_13 e k s h⟩
example : probes check_67a330f6da48_13 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第二十二条（节选）　市人民政府、两河沿岸区人民政府、园区管理机构应当在滨水公共空间内，按照有关标准规范设置下列设施：（一）在保证防洪安全的前提下，依法优化调整港口码头设施；（二）在保障行洪、输水、排水安全的前提下，改造和美化河道堤防、防洪排涝闸站和雨水管入河排口设施；（三）在重要空间节点设置安全美观、智慧节能、层次丰富、色彩协调的景观照明设施；（四）在适宜区域建设环境自动监测站或者临时性自动监测点位；（五）建设和改造各类海绵城市设施；（六）提升公共空间品质的其他设施。
逐项履行核对
-/
def check_411d801f030f_22 : Rule := ⟨.duty, "市人民政府、两河沿岸区人民政府、园区管理机构应当在滨水公共空间内，按照有关标准规范设置下列设施：", ["在保证防洪安全的前提下，依法优化调整港口码头设施", "在保障行洪、输水、排水安全的前提下，改造和美化河道堤防、防洪排涝闸站和雨水管入河排口设施", "在重要空间节点设置安全美观、智慧节能、层次丰富、色彩协调的景观照明设施", "在适宜区域建设环境自动监测站或者临时性自动监测点位", "建设和改造各类海绵城市设施", "提升公共空间品质的其他设施"]⟩
theorem rule_411d801f030f_22 (e : Evidence) (k : Nat) (s : String) (h : check_411d801f030f_22.items[k]? = some s) :
    (review check_411d801f030f_22 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_411d801f030f_22 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_411d801f030f_22 e k s h, applicable check_411d801f030f_22 e k s h⟩
example : probes check_411d801f030f_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第十六条（节选）　申报确认见义勇为人员应当如实提供下列材料：（一）申报人的身份证明；（二）书面申报材料；（三）可以证明见义勇为事实的材料。
逐项履行核对
-/
def check_58f8394d5e5b_16 : Rule := ⟨.duty, "申报确认见义勇为人员应当如实提供下列材料：", ["申报人的身份证明", "书面申报材料", "可以证明见义勇为事实的材料"]⟩
theorem rule_58f8394d5e5b_16 (e : Evidence) (k : Nat) (s : String) (h : check_58f8394d5e5b_16.items[k]? = some s) :
    (review check_58f8394d5e5b_16 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_58f8394d5e5b_16 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_58f8394d5e5b_16 e k s h, applicable check_58f8394d5e5b_16 e k s h⟩
example : probes check_58f8394d5e5b_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第二十六条（节选）　设置户外广告设施不得有下列情形：（一）影响建（构）筑物通风、采光、消防安全；（二）利用行道树或者损毁绿地；（三）擅自利用建（构）筑物玻璃幕墙、临街门窗；（四）擅自利用路面、临街建（构）筑物立柱、台阶踏步；（五）其他不符合国家、省相关标准和规范的情形。
逐项禁令核对
-/
def check_c19bf90261c5_26 : Rule := ⟨.prohibition, "设置户外广告设施不得有下列情形：", ["影响建（构）筑物通风、采光、消防安全", "利用行道树或者损毁绿地", "擅自利用建（构）筑物玻璃幕墙、临街门窗", "擅自利用路面、临街建（构）筑物立柱、台阶踏步", "其他不符合国家、省相关标准和规范的情形"]⟩
theorem rule_c19bf90261c5_26 (e : Evidence) (k : Nat) (s : String) (h : check_c19bf90261c5_26.items[k]? = some s) :
    (review check_c19bf90261c5_26 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c19bf90261c5_26 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_c19bf90261c5_26 e k s h, applicable check_c19bf90261c5_26 e k s h⟩
example : probes check_c19bf90261c5_26 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第十五条（节选）　教育督导主管部门实施教育督导时，可以行使下列职权：（一）听取被督导单位的情况汇报；（二）查阅、复制与督导事项有关的资料；（三）列席被督导单位有关会议和观摩教育教学、教研活动；（四）要求被督导单位就督导事项有关问题作出说明；（五）就督导事项有关问题开展调查；（六）对被督导单位的整改情况进行监督、检查；（七）提出对被督导单位或者相关负责人奖惩的建议；（八）指导学校开展内部监督活动，优化学校内部治理；（九）法律、法规规定的其他职权。
逐项职权核对
-/
def check_a851c0dc8868_15 : Rule := ⟨.power, "教育督导主管部门实施教育督导时，可以行使下列职权：", ["听取被督导单位的情况汇报", "查阅、复制与督导事项有关的资料", "列席被督导单位有关会议和观摩教育教学、教研活动", "要求被督导单位就督导事项有关问题作出说明", "就督导事项有关问题开展调查", "对被督导单位的整改情况进行监督、检查", "提出对被督导单位或者相关负责人奖惩的建议", "指导学校开展内部监督活动，优化学校内部治理", "法律、法规规定的其他职权"]⟩
theorem rule_a851c0dc8868_15 (e : Evidence) (k : Nat) (s : String) (h : check_a851c0dc8868_15.items[k]? = some s) :
    (review check_a851c0dc8868_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_a851c0dc8868_15 e (k+1) = resolve .power (e.acted s)) :=
  ⟨exception_iff check_a851c0dc8868_15 e k s h, applicable check_a851c0dc8868_15 e k s h⟩
example : probes check_a851c0dc8868_15 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside,
     .pending, .listedPower, .invalidIndex] := by rfl

end LocalLaw.Supplement
