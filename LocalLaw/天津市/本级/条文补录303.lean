import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文
第四十一条　入网餐饮服务提供者应当遵守下列要求：
（一）使用无毒、清洁的食品容器、餐具和包装材料，并对餐饮食品进行包装，避免送餐人员直接接触食品，确保送餐过程中食品不受污染；
（二）使用封签或者一次性封口包装袋等方式对配送的食品进行封装；
（三）在随餐小票或者清单上标注制作时间、经营者名称和联系方式以及网络平台名称等信息；
（四）提供具有保鲜、保温、冷藏或者冷冻等特殊要求食品的，应当采取保证食品安全的措施；
（五）法律、法规、规章规定的其他要求。
入网餐饮服务提供者应当逐步实现以“互联网+明厨亮灶”等方式公开食品加工制作过程，保障消费者对食品安全的知情权和监督权。具体办法由市食品安全监督管理部门制定。
分项义务 · 「入网餐饮服务提供者应当遵守下列要求：」
-/
def check_19272fb95564_41 := review .obligation 5
theorem rule_19272fb95564_41 (xs : List Item) :
    check_19272fb95564_41 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_19272fb95564_41 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_19272fb95564_41 (List.replicate 5 .yes) = .clear := by decide
example : check_19272fb95564_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_19272fb95564_41 (List.replicate 4 .no) = .wrongCount := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文
第五十八条　食品小作坊从事食品生产经营活动，应当遵守下列要求：
（一）按照许可的食品类别从事食品生产加工活动；
（二）接触直接入口食品从业人员应当持有有效健康证明；
（三）食品的工具、容器、包装材料，应当符合卫生要求和食品用包装材料标准，无毒、无害，应当一次性使用的包装容器和材料不得回收或者循环使用；
（四）用水符合国家规定的生活饮用水卫生标准；
（五）从业人员在生产加工过程中应当保持个人卫生，穿戴洁净的工作衣、帽，头发应置于帽内，将手洗净，不得化妆及佩带饰物，不得携带与食品生产无关的物品；
（六）使用的洗涤剂、消毒剂应当对人体安全、无害，防止对食品造成污染；
（七）不得分装、委托和受委托生产加工食品；
（八）采购和使用的原料、辅料应当符合国家有关规定和相关标准的要求；
（九）食品添加剂使用符合有关食品安全标准；
（十）法律、法规、规章规定的其他要求。
食品小作坊应当自行或者委托具有法定资质的食品检验机构对生产加工的食品进行检验，建立食品检验记录制度。
分项义务 · 「食品小作坊从事食品生产经营活动，应当遵守下列要求：」
-/
def check_19272fb95564_58 := review .obligation 10
theorem rule_19272fb95564_58 (xs : List Item) :
    check_19272fb95564_58 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_19272fb95564_58 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_19272fb95564_58 (List.replicate 10 .yes) = .clear := by decide
example : check_19272fb95564_58 (List.replicate 10 .unknown) = .pending := by decide
example : check_19272fb95564_58 (List.replicate 9 .no) = .wrongCount := by decide

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文
第十一条　滨海新区人民政府履行宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》规定的职责，并履行下列职责：
（一）组织编制实施滨海新区国土空间总体规划、详细规划、产业布局规划及其他专项规划；
（二）组织落实国家和本市支持滨海新区高质量发展的政策措施；
（三）统一推进综合交通和公共基础设施建设；
（四）推进落实港产城融合发展；
（五）市人民政府赋予的其他职责。
分项义务 · 「滨海新区人民政府履行宪法、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》规定的职责，并履行下列职责：」
-/
def check_3cc4e70e5bb8_11 := review .obligation 5
theorem rule_3cc4e70e5bb8_11 (xs : List Item) :
    check_3cc4e70e5bb8_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_3cc4e70e5bb8_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_3cc4e70e5bb8_11 (List.replicate 5 .yes) = .clear := by decide
example : check_3cc4e70e5bb8_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_3cc4e70e5bb8_11 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement
