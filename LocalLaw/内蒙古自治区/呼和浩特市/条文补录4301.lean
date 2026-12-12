import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第三十八条（节选）　物业服务人应当建立、保存下列档案和资料：（一）业主名册；（二）小区监控系统、电梯、消防、有限空间等共有部分档案及其管理、运行、维修、养护记录；（三）住宅装饰装修管理资料；（四）小区共有部分经营管理档案；（五）承接查验资料；（六）物业服务活动中形成的与业主利益相关的其他资料。
逐项履行核对
-/
def check_09efb66b2d87_38 : Rule := ⟨.duty, "物业服务人应当建立、保存下列档案和资料：", ["业主名册", "小区监控系统、电梯、消防、有限空间等共有部分档案及其管理、运行、维修、养护记录", "住宅装饰装修管理资料", "小区共有部分经营管理档案", "承接查验资料", "物业服务活动中形成的与业主利益相关的其他资料"]⟩
theorem rule_09efb66b2d87_38 (e : Evidence) (k : Nat) (s : String) (h : check_09efb66b2d87_38.items[k]? = some s) :
    (review check_09efb66b2d87_38 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_09efb66b2d87_38 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_09efb66b2d87_38 e k s h, applicable check_09efb66b2d87_38 e k s h⟩
example : probes check_09efb66b2d87_38 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第七条（节选）　在养犬管理工作中，城市管理综合执法部门应当履行下列职责：（一）对街面流动售犬、因养犬而破坏市容环境卫生等行为进行查处;（二）遗弃犬、遗失犬、流浪犬的捕捉及送交工作；（三）查处违法携犬出户的行为。
逐项履行核对
-/
def check_56534298c201_7 : Rule := ⟨.duty, "在养犬管理工作中，城市管理综合执法部门应当履行下列职责：", ["对街面流动售犬、因养犬而破坏市容环境卫生等行为进行查处", "遗弃犬、遗失犬、流浪犬的捕捉及送交工作", "查处违法携犬出户的行为"]⟩
theorem rule_56534298c201_7 (e : Evidence) (k : Nat) (s : String) (h : check_56534298c201_7.items[k]? = some s) :
    (review check_56534298c201_7 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_56534298c201_7 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_56534298c201_7 e k s h, applicable check_56534298c201_7 e k s h⟩
example : probes check_56534298c201_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第十四条（节选）　新建的基本菜田，建设单位应当向市农业和国土资源行政主管部门报送下列材料:（一）新建的基本菜田基本情况登记表，包括地理坐标、地块名称、四至范围、面积、基础设施建设情况等；（二）新建的基本菜田现状图。
逐项履行核对
-/
def check_e87c20c9ba9e_14 : Rule := ⟨.duty, "新建的基本菜田，建设单位应当向市农业和国土资源行政主管部门报送下列材料:", ["新建的基本菜田基本情况登记表，包括地理坐标、地块名称、四至范围、面积、基础设施建设情况等", "新建的基本菜田现状图"]⟩
theorem rule_e87c20c9ba9e_14 (e : Evidence) (k : Nat) (s : String) (h : check_e87c20c9ba9e_14.items[k]? = some s) :
    (review check_e87c20c9ba9e_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e87c20c9ba9e_14 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e87c20c9ba9e_14 e k s h, applicable check_e87c20c9ba9e_14 e k s h⟩
example : probes check_e87c20c9ba9e_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第十条（节选）　禁止任何人实施下列影响房屋使用安全的行为：（一）开挖房屋底层地面和地下室；（二）拆改公共建筑中具有抗震、防火功能的墙体；（三）法律、法规规定的其他行为。
逐项禁令核对
-/
def check_c6254c05db57_10 : Rule := ⟨.prohibition, "禁止任何人实施下列影响房屋使用安全的行为：", ["开挖房屋底层地面和地下室", "拆改公共建筑中具有抗震、防火功能的墙体", "法律、法规规定的其他行为"]⟩
theorem rule_c6254c05db57_10 (e : Evidence) (k : Nat) (s : String) (h : check_c6254c05db57_10.items[k]? = some s) :
    (review check_c6254c05db57_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c6254c05db57_10 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_c6254c05db57_10 e k s h, applicable check_c6254c05db57_10 e k s h⟩
example : probes check_c6254c05db57_10 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第二十三条（节选）　禁止在长城上从事下列活动：（一）取土、取砖（石）或者种植作物；（二）放养牲畜；（三）刻划、涂污；（四）架设、安装与长城保护无关的设施、设备；（五）驾驶交通工具，或者利用交通工具等跨越长城；（六）展示可能损坏长城的器具；（七）有组织地在未辟为参观游览区的长城点段举行活动；（八）法律、法规禁止的其他活动。
逐项禁令核对
-/
def check_c3a324e72b22_23 : Rule := ⟨.prohibition, "禁止在长城上从事下列活动：", ["取土、取砖（石）或者种植作物", "放养牲畜", "刻划、涂污", "架设、安装与长城保护无关的设施、设备", "驾驶交通工具，或者利用交通工具等跨越长城", "展示可能损坏长城的器具", "有组织地在未辟为参观游览区的长城点段举行活动", "法律、法规禁止的其他活动"]⟩
theorem rule_c3a324e72b22_23 (e : Evidence) (k : Nat) (s : String) (h : check_c3a324e72b22_23.items[k]? = some s) :
    (review check_c3a324e72b22_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c3a324e72b22_23 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_c3a324e72b22_23 e k s h, applicable check_c3a324e72b22_23 e k s h⟩
example : probes check_c3a324e72b22_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第二十四条（节选）　禁止在长城保护范围内从事下列活动：（一）随意倾倒垃圾、排放污水、丢弃危害长城安全的废弃物；（二）擅自进行取土、开沟、挖渠以及修建房址等活动；（三）修建坟墓；（四）开山、采石、采砂、采矿等破坏长城地形地貌的活动；（五）擅自砍伐林木等破坏长城生态环境的活动；（六）法律、法规禁止的其他活动。
逐项禁令核对
-/
def check_c3a324e72b22_24 : Rule := ⟨.prohibition, "禁止在长城保护范围内从事下列活动：", ["随意倾倒垃圾、排放污水、丢弃危害长城安全的废弃物", "擅自进行取土、开沟、挖渠以及修建房址等活动", "修建坟墓", "开山、采石、采砂、采矿等破坏长城地形地貌的活动", "擅自砍伐林木等破坏长城生态环境的活动", "法律、法规禁止的其他活动"]⟩
theorem rule_c3a324e72b22_24 (e : Evidence) (k : Nat) (s : String) (h : check_c3a324e72b22_24.items[k]? = some s) :
    (review check_c3a324e72b22_24 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c3a324e72b22_24 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_c3a324e72b22_24 e k s h, applicable check_c3a324e72b22_24 e k s h⟩
example : probes check_c3a324e72b22_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement
