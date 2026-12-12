import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文节选
第二十一条（节选）　禁止携带犬只进入下列场所：（一）医院、学校、办公场所和单位集体宿舍；（二）托儿所、幼儿园、少年宫以及婴儿、幼儿和少年活动的其他专门场所；（三）体育场馆、博物馆、图书馆、影剧院、网吧等公共文化娱乐场所；（四）出租汽车以外的公共交通工具及其候车室；（五）文物保护单位；（六）餐饮场所、商场、宾馆、商业步行街、农贸市场；（七）法律、法规以及市县级人民政府禁止的广场、公园和其他场所。
逐项禁令核对
-/
def check_3d12b3eb342e_21 : Rule := ⟨.prohibition, "禁止携带犬只进入下列场所：", ["医院、学校、办公场所和单位集体宿舍", "托儿所、幼儿园、少年宫以及婴儿、幼儿和少年活动的其他专门场所", "体育场馆、博物馆、图书馆、影剧院、网吧等公共文化娱乐场所", "出租汽车以外的公共交通工具及其候车室", "文物保护单位", "餐饮场所、商场、宾馆、商业步行街、农贸市场", "法律、法规以及市县级人民政府禁止的广场、公园和其他场所"]⟩
theorem rule_3d12b3eb342e_21 (e : Evidence) (k : Nat) (s : String) (h : check_3d12b3eb342e_21.items[k]? = some s) :
    (review check_3d12b3eb342e_21 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_3d12b3eb342e_21 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_3d12b3eb342e_21 e k s h, applicable check_3d12b3eb342e_21 e k s h⟩
example : probes check_3d12b3eb342e_21 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第二十三条（节选）　申请从事供热经营的企业应当具备下列条件：（一）有符合规划的供热区域；（二）有稳定、安全的热源；（三）有与供热规模相适应且符合国家节能环保标准的供热设施、设备；（四）有与其经济规模相适应的资金，有固定的经营场所、健全的服务和安全管理制度;（五）有具备相应的从业资格的供热技术人员和安全管理人员;（六）法律、法规规定的其他条件。
逐项履行核对
-/
def check_8899824e13c3_23 : Rule := ⟨.duty, "申请从事供热经营的企业应当具备下列条件：", ["有符合规划的供热区域", "有稳定、安全的热源", "有与供热规模相适应且符合国家节能环保标准的供热设施、设备", "有与其经济规模相适应的资金，有固定的经营场所、健全的服务和安全管理制度", "有具备相应的从业资格的供热技术人员和安全管理人员", "法律、法规规定的其他条件"]⟩
theorem rule_8899824e13c3_23 (e : Evidence) (k : Nat) (s : String) (h : check_8899824e13c3_23.items[k]? = some s) :
    (review check_8899824e13c3_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8899824e13c3_23 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8899824e13c3_23 e k s h, applicable check_8899824e13c3_23 e k s h⟩
example : probes check_8899824e13c3_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第十八条（节选）　建设单位迁移经过批准的煤矿文化遗产，应当事先完成下列工作：（一）提出迁移异地保护方案，报市人民政府文化主管部门批准；（二）做好煤矿文化遗产的测绘、摄像和文字记录，交市人民政府文化主管部门认可并保存；（三）落实迁移建设的地址和经费，并经过市人民政府文化主管部门确认。
逐项履行核对
-/
def check_734a06b70d45_18 : Rule := ⟨.duty, "建设单位迁移经过批准的煤矿文化遗产，应当事先完成下列工作：", ["提出迁移异地保护方案，报市人民政府文化主管部门批准", "做好煤矿文化遗产的测绘、摄像和文字记录，交市人民政府文化主管部门认可并保存", "落实迁移建设的地址和经费，并经过市人民政府文化主管部门确认"]⟩
theorem rule_734a06b70d45_18 (e : Evidence) (k : Nat) (s : String) (h : check_734a06b70d45_18.items[k]? = some s) :
    (review check_734a06b70d45_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_734a06b70d45_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_734a06b70d45_18 e k s h, applicable check_734a06b70d45_18 e k s h⟩
example : probes check_734a06b70d45_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第三十三条（节选）　煤矿文化遗产可以用于开展下列活动：（一）进行爱国主义和革命传统教育；（二）展示煤矿特色的生产过程；（三）展示辽源煤矿历史发展进程，纪念煤矿在辽源市建立、发展和繁荣过程中的贡献；（四）制作电影、电视、录像、出版物、音像制品、广告等；（五）从事煤矿文化遗产确定公布之前的生产、工作、生活活动；（六）其他参观游览活动。
逐项权限核对
-/
def check_734a06b70d45_33 : Rule := ⟨.option, "煤矿文化遗产可以用于开展下列活动：", ["进行爱国主义和革命传统教育", "展示煤矿特色的生产过程", "展示辽源煤矿历史发展进程，纪念煤矿在辽源市建立、发展和繁荣过程中的贡献", "制作电影、电视、录像、出版物、音像制品、广告等", "从事煤矿文化遗产确定公布之前的生产、工作、生活活动", "其他参观游览活动"]⟩
theorem rule_734a06b70d45_33 (e : Evidence) (k : Nat) (s : String) (h : check_734a06b70d45_33.items[k]? = some s) :
    (review check_734a06b70d45_33 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_734a06b70d45_33 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_734a06b70d45_33 e k s h, applicable check_734a06b70d45_33 e k s h⟩
example : probes check_734a06b70d45_33 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
