import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文节选
第七条（节选）　市人民政府自然资源和规划部门修改滨水区域总体规划，应当对规划实施情况进行评估和科学论证，并依照本条例第六条规定的程序报批。
同案两步履行核对
-/
def check_0208da6facf8_7 : Rule :=
  ⟨"市人民政府自然资源和规划部门修改滨水区域总体规划，应当", "对规划实施情况进行评估和科学论证", "并", "依照本条例第六条规定的程序报批", .must⟩
theorem rule_0208da6facf8_7 (e : Evidence) :
    review check_0208da6facf8_7 e = .met ↔ complete check_0208da6facf8_7 e :=
  met_iff check_0208da6facf8_7 e
example : tests check_0208da6facf8_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第二十二条（节选）　经批准设立的机动车清洗和维修场所应当配置污水、废液沉淀处理设施，不得直接将污水、废液向市政污水管网和路面排放。
同案履行及禁止核对
-/
def check_9713ae27cae4_22 : Rule :=
  ⟨"经批准设立的机动车清洗和维修场所应当", "配置污水、废液沉淀处理设施", "不得", "直接将污水、废液向市政污水管网和路面排放", .mustNot⟩
theorem rule_9713ae27cae4_22 (e : Evidence) :
    review check_9713ae27cae4_22 e = .met ↔ complete check_9713ae27cae4_22 e :=
  met_iff check_9713ae27cae4_22 e
example : tests check_9713ae27cae4_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第二十八条（节选）　运输煤炭、土方、砂石、水泥、垃圾、灰浆等散装、流体物料的车辆，应当采取密闭、包扎、覆盖等措施，不得遗撒物料。
同案履行及禁止核对
-/
def check_756c57fa6d76_28 : Rule :=
  ⟨"运输煤炭、土方、砂石、水泥、垃圾、灰浆等散装、流体物料的车辆，应当", "采取密闭、包扎、覆盖等措施", "不得", "遗撒物料", .mustNot⟩
theorem rule_756c57fa6d76_28 (e : Evidence) :
    review check_756c57fa6d76_28 e = .met ↔ complete check_756c57fa6d76_28 e :=
  met_iff check_756c57fa6d76_28 e
example : tests check_756c57fa6d76_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
