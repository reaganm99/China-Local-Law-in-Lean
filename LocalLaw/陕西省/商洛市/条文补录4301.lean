import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第十一条（节选）　业主依法享有下列权利：（一）参加业主大会会议，发表意见，行使投票权；（二）选举业主委员会，并享有被选举权；（三）监督业主委员会或者物业管理委员会的工作和物业服务企业履行物业服务合同；（四）对共有部分、共用设施设备和业主共有资金使用管理的知情权、决定权和监督权；（五）就制订或者修改管理规约、业主大会议事规则、物业服务合同及其他物业服务事项提出意见和建议；（六）法律、法规规定的其他权利。
逐项权利核对
-/
def check_fce4f4cb8ec2_11 : Rule := ⟨.right, "业主依法享有下列权利：", ["参加业主大会会议，发表意见，行使投票权", "选举业主委员会，并享有被选举权", "监督业主委员会或者物业管理委员会的工作和物业服务企业履行物业服务合同", "对共有部分、共用设施设备和业主共有资金使用管理的知情权、决定权和监督权", "就制订或者修改管理规约、业主大会议事规则、物业服务合同及其他物业服务事项提出意见和建议", "法律、法规规定的其他权利"]⟩
theorem rule_fce4f4cb8ec2_11 (e : Evidence) (k : Nat) (s : String) (h : check_fce4f4cb8ec2_11.items[k]? = some s) :
    (review check_fce4f4cb8ec2_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fce4f4cb8ec2_11 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_fce4f4cb8ec2_11 e k s h, applicable check_fce4f4cb8ec2_11 e k s h⟩
example : probes check_fce4f4cb8ec2_11 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第十二条（节选）　单位申请养犬登记的，应当符合下列条件：（一）用于文物场所、仓库、施工场地看护或者其他合理用途;（二）有健全的养犬管理制度和管理人员;（三）有犬笼、犬舍、围墙等圈养设施;（四）取得有效的犬只免疫证明。
逐项履行核对
-/
def check_2c9f7054c36e_12 : Rule := ⟨.duty, "单位申请养犬登记的，应当符合下列条件：", ["用于文物场所、仓库、施工场地看护或者其他合理用途", "有健全的养犬管理制度和管理人员", "有犬笼、犬舍、围墙等圈养设施", "取得有效的犬只免疫证明"]⟩
theorem rule_2c9f7054c36e_12 (e : Evidence) (k : Nat) (s : String) (h : check_2c9f7054c36e_12.items[k]? = some s) :
    (review check_2c9f7054c36e_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_2c9f7054c36e_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_2c9f7054c36e_12 e k s h, applicable check_2c9f7054c36e_12 e k s h⟩
example : probes check_2c9f7054c36e_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第十八条（节选）　公民应当弘扬家庭美德，传承良好家风，自觉遵守下列行为规范：（一）树立和传承优良家风，弘扬中华民族家庭美德；（二）孝敬尊重长辈，履行赡养、扶助和保护的义务，不忽视、冷落、虐待、遗弃老年人；（三）夫妻和睦，互相忠实，互相尊重，互相关爱，平等相待，拒绝家庭暴力；（四）关心爱护未成年人，言传身教，教育引导未成年人养成良好思想、品行和习惯，不溺爱、放任、纵容未成年人；（五）其他应当遵守的家庭文明行为规范。
逐项履行核对
-/
def check_230b6b215b5e_18 : Rule := ⟨.duty, "公民应当弘扬家庭美德，传承良好家风，自觉遵守下列行为规范：", ["树立和传承优良家风，弘扬中华民族家庭美德", "孝敬尊重长辈，履行赡养、扶助和保护的义务，不忽视、冷落、虐待、遗弃老年人", "夫妻和睦，互相忠实，互相尊重，互相关爱，平等相待，拒绝家庭暴力", "关心爱护未成年人，言传身教，教育引导未成年人养成良好思想、品行和习惯，不溺爱、放任、纵容未成年人", "其他应当遵守的家庭文明行为规范"]⟩
theorem rule_230b6b215b5e_18 (e : Evidence) (k : Nat) (s : String) (h : check_230b6b215b5e_18.items[k]? = some s) :
    (review check_230b6b215b5e_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_230b6b215b5e_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_230b6b215b5e_18 e k s h, applicable check_230b6b215b5e_18 e k s h⟩
example : probes check_230b6b215b5e_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第二十八条（节选）　市、县（区）住房和城乡建设部门在监督检查海绵城市建设时，有权采取下列措施：（一）要求被检查单位提供有关海绵城市建设工程质量的文件和资料；（二）进入被检查单位施工现场进行检查；（三）发现有影响海绵城市建设工程质量问题时，责令改正。
逐项权利核对
-/
def check_1b6df95c55ff_28 : Rule := ⟨.right, "市、县（区）住房和城乡建设部门在监督检查海绵城市建设时，有权采取下列措施：", ["要求被检查单位提供有关海绵城市建设工程质量的文件和资料", "进入被检查单位施工现场进行检查", "发现有影响海绵城市建设工程质量问题时，责令改正"]⟩
theorem rule_1b6df95c55ff_28 (e : Evidence) (k : Nat) (s : String) (h : check_1b6df95c55ff_28.items[k]? = some s) :
    (review check_1b6df95c55ff_28 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1b6df95c55ff_28 e (k+1) = resolve .right (e.acted s)) :=
  ⟨exception_iff check_1b6df95c55ff_28 e k s h, applicable check_1b6df95c55ff_28 e k s h⟩
example : probes check_1b6df95c55ff_28 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside,
     .pending, .listedRight, .invalidIndex] := by rfl

end LocalLaw.Supplement
