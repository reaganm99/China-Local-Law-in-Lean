import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第十四条（节选）　农村生活垃圾由单位、家庭和个人按照以下方式分类、利用、处理：（一）可回收垃圾（包括废弃纸类、塑料、金属、玻璃、织物等可回收物），可以售卖或者由村（社区）统一收集，交相关企业回收利用；（二）庭院产生的秸秆、玉米芯、干植物茎叶、废旧纸张及卫生纸等垃圾，可以依法资源化利用，禁止露天焚烧；（三）有害垃圾（包括农药包装废弃物、电池、过期药品等有害物），送至村（社区）指定收集点或收集容器内，由村（社区）转移到县（市、区）或者乡（镇）、街道所设定的集中贮存点依法处理；（四）可沤肥垃圾（包括厨余垃圾、鲜植物枝叶、散养畜禽粪便等可沤肥物），以堆肥、还田等方式处理；（五）其他垃圾运送至村（社区）设置的堆集点，由村（社区）处理，或者按照相关规定处理。
连续编号分项核对·列举事项的分项归属
-/
def check_50c6c4896d6c_14 : Rule :=
  ⟨"农村生活垃圾由单位、家庭和个人按照以下方式分类、利用、处理：", .candidate, ["可回收垃圾（包括废弃纸类、塑料、金属、玻璃、织物等可回收物），可以售卖或者由村（社区）统一收集，交相关企业回收利用", "庭院产生的秸秆、玉米芯、干植物茎叶、废旧纸张及卫生纸等垃圾，可以依法资源化利用，禁止露天焚烧", "有害垃圾（包括农药包装废弃物、电池、过期药品等有害物），送至村（社区）指定收集点或收集容器内，由村（社区）转移到县（市、区）或者乡（镇）、街道所设定的集中贮存点依法处理", "可沤肥垃圾（包括厨余垃圾、鲜植物枝叶、散养畜禽粪便等可沤肥物），以堆肥、还田等方式处理", "其他垃圾运送至村（社区）设置的堆集点，由村（社区）处理，或者按照相关规定处理"]⟩
theorem rule_50c6c4896d6c_14 (e : Evidence) :
    confirmed check_50c6c4896d6c_14 e = true ↔ e.sameCase = true ∧ e.common check_50c6c4896d6c_14.head = .yes ∧
      (∃ s ∈ check_50c6c4896d6c_14.items, matched check_50c6c4896d6c_14 e s = true) ∧
      (requiresAll check_50c6c4896d6c_14.mode = true → ∀ s ∈ check_50c6c4896d6c_14.items, accounted check_50c6c4896d6c_14 e s = true) :=
  confirmed_iff check_50c6c4896d6c_14 e
set_option maxRecDepth 4096 in
example : tests check_50c6c4896d6c_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第十六条（节选）　在维护社区和谐方面，自觉遵守下列文明行为规范：（一）不占用公共空间、公共设施；不乱搭乱建，不在公共走廊、楼梯间、阳台外、窗外、屋顶等空间悬挂或者堆放物品；（二）不得侵占、损坏公共绿地；（三）控制家庭室内活动和装修噪声，避免干扰他人正常生活；（四）规范有序停放车辆，不得影响其它车辆通行；电动车在指定位置充电；（五）不从建筑物向外抛掷、抛洒物品；（六）与邻里和睦相处，互帮互助，依法、友善处理矛盾纠纷；（七）其他维护社区和谐的文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_e609d94b809c_16 : Rule :=
  ⟨"在维护社区和谐方面，自觉遵守下列文明行为规范：", .candidate, ["不占用公共空间、公共设施；不乱搭乱建，不在公共走廊、楼梯间、阳台外、窗外、屋顶等空间悬挂或者堆放物品", "不得侵占、损坏公共绿地", "控制家庭室内活动和装修噪声，避免干扰他人正常生活", "规范有序停放车辆，不得影响其它车辆通行；电动车在指定位置充电", "不从建筑物向外抛掷、抛洒物品", "与邻里和睦相处，互帮互助，依法、友善处理矛盾纠纷", "其他维护社区和谐的文明行为规范"]⟩
theorem rule_e609d94b809c_16 (e : Evidence) :
    confirmed check_e609d94b809c_16 e = true ↔ e.sameCase = true ∧ e.common check_e609d94b809c_16.head = .yes ∧
      (∃ s ∈ check_e609d94b809c_16.items, matched check_e609d94b809c_16 e s = true) ∧
      (requiresAll check_e609d94b809c_16.mode = true → ∀ s ∈ check_e609d94b809c_16.items, accounted check_e609d94b809c_16 e s = true) :=
  confirmed_iff check_e609d94b809c_16 e
set_option maxRecDepth 4096 in
example : tests check_e609d94b809c_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第九条（节选）　街道办事处（乡镇人民政府）应当建立物业管理协调会议制度，负责召集县（市、区）物业管理行政主管部门、公安派出所、司法所、居（村）民委员会、建设单位和物业服务企业等相关单位或者机构人员、业主委员会委员或者业主代表，协调解决下列事项：（一）具备成立业主大会条件而未依法成立；（二）业主委员会未依法履行职责；（三）业主委员会委员不足半数或者未依法换届；（四）物业服务企业未依法撤离和办理交接手续；（五）物业管理服务过程中发生的纠纷；（六）其他需要协调解决的物业管理事项。
连续编号分项核对·列举事项的分项归属
-/
def check_834934156f6d_9 : Rule :=
  ⟨"街道办事处（乡镇人民政府）应当建立物业管理协调会议制度，负责召集县（市、区）物业管理行政主管部门、公安派出所、司法所、居（村）民委员会、建设单位和物业服务企业等相关单位或者机构人员、业主委员会委员或者业主代表，协调解决下列事项：", .candidate, ["具备成立业主大会条件而未依法成立", "业主委员会未依法履行职责", "业主委员会委员不足半数或者未依法换届", "物业服务企业未依法撤离和办理交接手续", "物业管理服务过程中发生的纠纷", "其他需要协调解决的物业管理事项"]⟩
theorem rule_834934156f6d_9 (e : Evidence) :
    confirmed check_834934156f6d_9 e = true ↔ e.sameCase = true ∧ e.common check_834934156f6d_9.head = .yes ∧
      (∃ s ∈ check_834934156f6d_9.items, matched check_834934156f6d_9 e s = true) ∧
      (requiresAll check_834934156f6d_9.mode = true → ∀ s ∈ check_834934156f6d_9.items, accounted check_834934156f6d_9 e s = true) :=
  confirmed_iff check_834934156f6d_9 e
set_option maxRecDepth 4096 in
example : tests check_834934156f6d_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
