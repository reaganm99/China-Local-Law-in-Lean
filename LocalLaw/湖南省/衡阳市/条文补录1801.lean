import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文节选
第三条（节选）　区人民政府、乡（镇）人民政府和街道办事处应当按照规定职责，做好滨水区域规划管理有关工作。
依明示要求办理
-/
def check_0208da6facf8_3 : Rule := ⟨"区人民政府、乡（镇）人民政府和街道办事处", .instruction, "按照规定职责", "做好滨水区域规划管理有关工作"⟩
theorem rule_0208da6facf8_3 (e : Evidence) :
    review check_0208da6facf8_3 e = .missing ↔ gap check_0208da6facf8_3 e :=
  gap_iff check_0208da6facf8_3 e
example : tests check_0208da6facf8_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文节选
第十一条（节选）　市、区人民政府及其相关部门应当根据滨水区域总体规划，加强对滨水区域内的文物古迹、历史建筑、古树名木等的保护。
依明示要求办理
-/
def check_0208da6facf8_11 : Rule := ⟨"市、区人民政府及其相关部门", .instruction, "根据滨水区域总体规划", "加强对滨水区域内的文物古迹、历史建筑、古树名木等的保护"⟩
theorem rule_0208da6facf8_11 (e : Evidence) :
    review check_0208da6facf8_11 e = .missing ↔ gap check_0208da6facf8_11 e :=
  gap_iff check_0208da6facf8_11 e
example : tests check_0208da6facf8_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第五条（节选）　衡阳市人民政府应当根据综合管理实际需要，完善综合执法体制，
根据实际情况办理
-/
def check_9713ae27cae4_5 : Rule := ⟨"衡阳市人民政府", .circumstance, "根据综合管理实际需要", "完善综合执法体制"⟩
theorem rule_9713ae27cae4_5 (e : Evidence) :
    review check_9713ae27cae4_5 e = .missing ↔ gap check_9713ae27cae4_5 e :=
  gap_iff check_9713ae27cae4_5 e
example : tests check_9713ae27cae4_5 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第五条（节选）　市、县（市、区）人民政府其他相关部门以及乡（镇）人民政府、街道办事处应当按照各自工作职责，共同做好市容环境卫生管理相关工作。
依明示要求办理
-/
def check_756c57fa6d76_5 : Rule := ⟨"市、县（市、区）人民政府其他相关部门以及乡（镇）人民政府、街道办事处", .instruction, "按照各自工作职责", "共同做好市容环境卫生管理相关工作"⟩
theorem rule_756c57fa6d76_5 (e : Evidence) :
    review check_756c57fa6d76_5 e = .missing ↔ gap check_756c57fa6d76_5 e :=
  gap_iff check_756c57fa6d76_5 e
example : tests check_756c57fa6d76_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第七条（节选）　市、县（市、区）人民政府应当结合本地实际情况，采取措施，
结合特定情况办理
-/
def check_756c57fa6d76_7 : Rule := ⟨"市、县（市、区）人民政府", .consider, "结合本地实际情况", "采取措施"⟩
theorem rule_756c57fa6d76_7 (e : Evidence) :
    review check_756c57fa6d76_7 e = .missing ↔ gap check_756c57fa6d76_7 e :=
  gap_iff check_756c57fa6d76_7 e
example : tests check_756c57fa6d76_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第二十五条（节选）　城市管理部门应当根据环境卫生设施专项规划及国家标准，管理和维护公共厕所、垃圾中转站、垃圾投放点、垃圾箱（筒）、垃圾消纳场所、垃圾处置场所等环境卫生设施。
依明示要求办理
-/
def check_756c57fa6d76_25 : Rule := ⟨"城市管理部门", .instruction, "根据环境卫生设施专项规划及国家标准", "管理和维护公共厕所、垃圾中转站、垃圾投放点、垃圾箱（筒）、垃圾消纳场所、垃圾处置场所等环境卫生设施"⟩
theorem rule_756c57fa6d76_25 (e : Evidence) :
    review check_756c57fa6d76_25 e = .missing ↔ gap check_756c57fa6d76_25 e :=
  gap_iff check_756c57fa6d76_25 e
example : tests check_756c57fa6d76_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第二十六条（节选）　住宅小区新建、新区开发、旧区改造、道路新建等项目，应当依照国家有关规定，配套设置公共厕所、垃圾中转站、垃圾投放点、垃圾箱（筒）等环境卫生设施，
依明示要求办理
-/
def check_756c57fa6d76_26 : Rule := ⟨"住宅小区新建、新区开发、旧区改造、道路新建等项目，", .instruction, "依照国家有关规定", "配套设置公共厕所、垃圾中转站、垃圾投放点、垃圾箱（筒）等环境卫生设施"⟩
theorem rule_756c57fa6d76_26 (e : Evidence) :
    review check_756c57fa6d76_26 e = .missing ↔ gap check_756c57fa6d76_26 e :=
  gap_iff check_756c57fa6d76_26 e
example : tests check_756c57fa6d76_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当按照国家、省规定的卫生标准，开展卫生城市、卫生县城、卫生乡（镇）、卫生村（居）委会和文明卫生单位创建活动。
依明示要求办理
-/
def check_5f325bef89f7_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .instruction, "按照国家、省规定的卫生标准", "开展卫生城市、卫生县城、卫生乡（镇）、卫生村（居）委会和文明卫生单位创建活动"⟩
theorem rule_5f325bef89f7_7 (e : Evidence) :
    review check_5f325bef89f7_7 e = .missing ↔ gap check_5f325bef89f7_7 e :=
  gap_iff check_5f325bef89f7_7 e
example : tests check_5f325bef89f7_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
