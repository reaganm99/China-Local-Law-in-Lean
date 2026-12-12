import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第三十一条（节选）　刘公岛管理机构和市有关部门，应当充分利用各类教育基地的优势，
办理程度核对
-/
def check_c4c35e0d212c_31 : Rule := ⟨"刘公岛管理机构和市有关部门，", .quality, "充分", "利用各类教育基地的优势"⟩
theorem rule_c4c35e0d212c_31 (e : Evidence) :
    review check_c4c35e0d212c_31 e = .met ↔ fulfilled check_c4c35e0d212c_31 e :=
  met_iff check_c4c35e0d212c_31 e
example : tests check_c4c35e0d212c_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第十二条（节选）　建立地方性法规项目库和编制年度地方性法规制定计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_8dabf71afec6_12 : Rule := ⟨"建立地方性法规项目库和编制年度地方性法规制定计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_8dabf71afec6_12 (e : Evidence) :
    review check_8dabf71afec6_12 e = .met ↔ fulfilled check_8dabf71afec6_12 e :=
  met_iff check_8dabf71afec6_12 e
example : tests check_8dabf71afec6_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第五十四条（节选）　市人民代表大会有关的专门委员会、常务委员会相关工作机构应当提前参与法规草案起草工作。
行动时效性核对
-/
def check_8dabf71afec6_54 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会相关工作机构", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_8dabf71afec6_54 (e : Evidence) :
    review check_8dabf71afec6_54 e = .met ↔ fulfilled check_8dabf71afec6_54 e :=
  met_iff check_8dabf71afec6_54 e
example : tests check_8dabf71afec6_54 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第十八条（节选）　新建居民住宅的供水设施应当按照一户一表、集中设置的要求进行设计和建设。
行动与明示依据核对
-/
def check_0aad0ee87cbc_18 : Rule := ⟨"新建居民住宅的供水设施", .reference, "按照一户一表、集中设置的要求", "进行设计和建设"⟩
theorem rule_0aad0ee87cbc_18 (e : Evidence) :
    review check_0aad0ee87cbc_18 e = .met ↔ fulfilled check_0aad0ee87cbc_18 e :=
  met_iff check_0aad0ee87cbc_18 e
example : tests check_0aad0ee87cbc_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第三十四条（节选）　市、区（县级市）人民政府应当依法采取有效措施，
行动合法性核对
-/
def check_0aad0ee87cbc_34 : Rule := ⟨"市、区（县级市）人民政府", .lawful, "依法", "采取有效措施"⟩
theorem rule_0aad0ee87cbc_34 (e : Evidence) :
    review check_0aad0ee87cbc_34 e = .met ↔ fulfilled check_0aad0ee87cbc_34 e :=
  met_iff check_0aad0ee87cbc_34 e
example : tests check_0aad0ee87cbc_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第三十九条（节选）　市、区（县级市）人民政府城乡供水、生态环境、卫生健康等部门，应当按照各自职责对城乡供水安全工作进行监督检查，
行动与明示依据核对
-/
def check_0aad0ee87cbc_39 : Rule := ⟨"市、区（县级市）人民政府城乡供水、生态环境、卫生健康等部门，", .reference, "按照各自职责", "对城乡供水安全工作进行监督检查"⟩
theorem rule_0aad0ee87cbc_39 (e : Evidence) :
    review check_0aad0ee87cbc_39 e = .met ↔ fulfilled check_0aad0ee87cbc_39 e :=
  met_iff check_0aad0ee87cbc_39 e
example : tests check_0aad0ee87cbc_39 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第二十一条（节选）　养老服务综合信息平台应当充分利用平台优势，
办理程度核对
-/
def check_f9d788f9021c_21 : Rule := ⟨"养老服务综合信息平台", .quality, "充分", "利用平台优势"⟩
theorem rule_f9d788f9021c_21 (e : Evidence) :
    review check_f9d788f9021c_21 e = .met ↔ fulfilled check_f9d788f9021c_21 e :=
  met_iff check_f9d788f9021c_21 e
example : tests check_f9d788f9021c_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
原文节选
第十八条（节选）　对无民事行为能力人和限制民事行为能力人负有监护责任的单位和个人，应当依法履行监护职责，
行动合法性核对
-/
def check_58940e2b3e6b_18 : Rule := ⟨"对无民事行为能力人和限制民事行为能力人负有监护责任的单位和个人，", .lawful, "依法", "履行监护职责"⟩
theorem rule_58940e2b3e6b_18 (e : Evidence) :
    review check_58940e2b3e6b_18 e = .met ↔ fulfilled check_58940e2b3e6b_18 e :=
  met_iff check_58940e2b3e6b_18 e
example : tests check_58940e2b3e6b_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第七条（节选）　海洋综合开发利用应当充分保障海上交通安全。
办理程度核对
-/
def check_8fc48d1f0467_7 : Rule := ⟨"海洋综合开发利用", .quality, "充分", "保障海上交通安全"⟩
theorem rule_8fc48d1f0467_7 (e : Evidence) :
    review check_8fc48d1f0467_7 e = .met ↔ fulfilled check_8fc48d1f0467_7 e :=
  met_iff check_8fc48d1f0467_7 e
example : tests check_8fc48d1f0467_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第十五条（节选）　天气、海况恶劣时，船舶修造企业应当妥善采取安全保障措施，
办理程度核对
-/
def check_8fc48d1f0467_15 : Rule := ⟨"天气、海况恶劣时，船舶修造企业", .quality, "妥善", "采取安全保障措施"⟩
theorem rule_8fc48d1f0467_15 (e : Evidence) :
    review check_8fc48d1f0467_15 e = .met ↔ fulfilled check_8fc48d1f0467_15 e :=
  met_iff check_8fc48d1f0467_15 e
example : tests check_8fc48d1f0467_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第二十九条（节选）　滨海旅游项目开发应当严格保护海岸带生态环境，
办理程度核对
-/
def check_329ec2c4b1d8_29 : Rule := ⟨"滨海旅游项目开发", .quality, "严格", "保护海岸带生态环境"⟩
theorem rule_329ec2c4b1d8_29 (e : Evidence) :
    review check_329ec2c4b1d8_29 e = .met ↔ fulfilled check_329ec2c4b1d8_29 e :=
  met_iff check_329ec2c4b1d8_29 e
example : tests check_329ec2c4b1d8_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第八条（节选）　生活垃圾应当按照可回收物、有害垃圾、厨余垃圾和其他垃圾的标准进行分类，
行动与明示依据核对
-/
def check_4bcd00716b3e_8 : Rule := ⟨"生活垃圾", .reference, "按照可回收物、有害垃圾、厨余垃圾和其他垃圾的标准", "进行分类"⟩
theorem rule_4bcd00716b3e_8 (e : Evidence) :
    review check_4bcd00716b3e_8 e = .met ↔ fulfilled check_4bcd00716b3e_8 e :=
  met_iff check_4bcd00716b3e_8 e
example : tests check_4bcd00716b3e_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第二十六条（节选）　城市项目设计应当优先考虑地域性特征，
行动优先性核对
-/
def check_a351da003a05_26 : Rule := ⟨"城市项目设计", .priority, "优先", "考虑地域性特征"⟩
theorem rule_a351da003a05_26 (e : Evidence) :
    review check_a351da003a05_26 e = .met ↔ fulfilled check_a351da003a05_26 e :=
  met_iff check_a351da003a05_26 e
example : tests check_a351da003a05_26 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第七十条（节选）　市、区（县级市）人民政府有关部门和公共服务单位应当充分利用智慧城市管理信息平台，
办理程度核对
-/
def check_a351da003a05_70 : Rule := ⟨"市、区（县级市）人民政府有关部门和公共服务单位", .quality, "充分", "利用智慧城市管理信息平台"⟩
theorem rule_a351da003a05_70 (e : Evidence) :
    review check_a351da003a05_70 e = .met ↔ fulfilled check_a351da003a05_70 e :=
  met_iff check_a351da003a05_70 e
example : tests check_a351da003a05_70 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第二十三条（节选）　建设用水应当优先使用建筑基坑水、再生水等非常规水。
行动优先性核对
-/
def check_96c2df1d4fe3_23 : Rule := ⟨"建设用水", .priority, "优先", "使用建筑基坑水、再生水等非常规水"⟩
theorem rule_96c2df1d4fe3_23 (e : Evidence) :
    review check_96c2df1d4fe3_23 e = .met ↔ fulfilled check_96c2df1d4fe3_23 e :=
  met_iff check_96c2df1d4fe3_23 e
example : tests check_96c2df1d4fe3_23 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第二十四条（节选）　城市绿化应当优先选用节水耐旱型植被。
行动优先性核对
-/
def check_96c2df1d4fe3_24 : Rule := ⟨"城市绿化", .priority, "优先", "选用节水耐旱型植被"⟩
theorem rule_96c2df1d4fe3_24 (e : Evidence) :
    review check_96c2df1d4fe3_24 e = .met ↔ fulfilled check_96c2df1d4fe3_24 e :=
  met_iff check_96c2df1d4fe3_24 e
example : tests check_96c2df1d4fe3_24 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第二十五条（节选）　洗车、洗浴、游泳、水上娱乐、高尔夫球场、人工滑雪场和宾馆等服务业用水单位，应当严格执行用水定额，
办理程度核对
-/
def check_96c2df1d4fe3_25 : Rule := ⟨"洗车、洗浴、游泳、水上娱乐、高尔夫球场、人工滑雪场和宾馆等服务业用水单位，", .quality, "严格", "执行用水定额"⟩
theorem rule_96c2df1d4fe3_25 (e : Evidence) :
    review check_96c2df1d4fe3_25 e = .met ↔ fulfilled check_96c2df1d4fe3_25 e :=
  met_iff check_96c2df1d4fe3_25 e
example : tests check_96c2df1d4fe3_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
