import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第二十条（节选）　车辆在运行中出现故障不能继续运营时，经营者或其驾驶员、乘务员应当安排乘客转乘同线路后序车辆，同线路后序车辆不得拒绝和重复收费。
同句分段核对义务与禁止
-/
def check_1af9c50b099a_20 : Rule :=
  ⟨⟨"车辆在运行中出现故障不能继续运营时，经营者或其驾驶员、乘务员", .duty, "安排乘客转乘同线路后序车辆"⟩, ⟨"同线路后序车辆", .ban, "拒绝和重复收费"⟩⟩
theorem rule_1af9c50b099a_20 (a b : Evidence) :
    review check_1af9c50b099a_20 a b =
      (interpret check_1af9c50b099a_20.first.mode .yes, interpret check_1af9c50b099a_20.second.mode .yes) ↔
      (a.applies check_1af9c50b099a_20.first = .yes ∧ a.occurrence check_1af9c50b099a_20.first = .yes) ∧
      (b.applies check_1af9c50b099a_20.second = .yes ∧ b.occurrence check_1af9c50b099a_20.second = .yes) :=
  review_iff check_1af9c50b099a_20 a b
example : tests check_1af9c50b099a_20 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第二十二条（节选）　建设工程项目配套绿化工程应当与主体工程同步规划、同步设计、同步交付使用；确因季节等原因不能同时完成的，配套绿化工程完成的时间不得迟于主体工程竣工后六个月。
同句分段核对义务与禁止
-/
def check_141d63126827_22 : Rule :=
  ⟨⟨"建设工程项目配套绿化工程", .duty, "与主体工程同步规划、同步设计、同步交付使用"⟩, ⟨"确因季节等原因不能同时完成的，配套绿化工程完成的时间", .ban, "迟于主体工程竣工后六个月"⟩⟩
theorem rule_141d63126827_22 (a b : Evidence) :
    review check_141d63126827_22 a b =
      (interpret check_141d63126827_22.first.mode .yes, interpret check_141d63126827_22.second.mode .yes) ↔
      (a.applies check_141d63126827_22.first = .yes ∧ a.occurrence check_141d63126827_22.first = .yes) ∧
      (b.applies check_141d63126827_22.second = .yes ∧ b.occurrence check_141d63126827_22.second = .yes) :=
  review_iff check_141d63126827_22 a b
example : tests check_141d63126827_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第五条（节选）　宗教活动必须在宪法、法律、法规允许的范围内进行，任何组织和个人不得利用宗教进行违法活动。
同句分段核对义务与禁止
-/
def check_95f689ff31a6_5 : Rule :=
  ⟨⟨"宗教活动", .duty, "在宪法、法律、法规允许的范围内进行"⟩, ⟨"任何组织和个人", .ban, "利用宗教进行违法活动"⟩⟩
theorem rule_95f689ff31a6_5 (a b : Evidence) :
    review check_95f689ff31a6_5 a b =
      (interpret check_95f689ff31a6_5.first.mode .yes, interpret check_95f689ff31a6_5.second.mode .yes) ↔
      (a.applies check_95f689ff31a6_5.first = .yes ∧ a.occurrence check_95f689ff31a6_5.first = .yes) ∧
      (b.applies check_95f689ff31a6_5.second = .yes ∧ b.occurrence check_95f689ff31a6_5.second = .yes) :=
  review_iff check_95f689ff31a6_5 a b
example : tests check_95f689ff31a6_5 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第三十一条（节选）　市、区人民政府及其有关部门应当开发适合残疾人就业的公益性岗位，政府开发的公益性岗位应当按照规定安置符合条件的残疾人。
同句分段核对义务与义务
-/
def check_088f7da97324_31 : Rule :=
  ⟨⟨"市、区人民政府及其有关部门", .duty, "开发适合残疾人就业的公益性岗位"⟩, ⟨"政府开发的公益性岗位", .duty, "按照规定安置符合条件的残疾人"⟩⟩
theorem rule_088f7da97324_31 (a b : Evidence) :
    review check_088f7da97324_31 a b =
      (interpret check_088f7da97324_31.first.mode .yes, interpret check_088f7da97324_31.second.mode .yes) ↔
      (a.applies check_088f7da97324_31.first = .yes ∧ a.occurrence check_088f7da97324_31.first = .yes) ∧
      (b.applies check_088f7da97324_31.second = .yes ∧ b.occurrence check_088f7da97324_31.second = .yes) :=
  review_iff check_088f7da97324_31 a b
example : tests check_088f7da97324_31 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第三十五条（节选）　同方向划有三条（含）以上机动车道的，在设有禁令标志指示不得驶入快速车道的路段，慢速车道行驶的车辆不得借用快速车道超车。
同句分段核对禁止与禁止
-/
def check_d0d85bf6baa2_35 : Rule :=
  ⟨⟨"同方向划有三条（含）以上机动车道的，在设有禁令标志指示", .ban, "驶入快速车道的路段"⟩, ⟨"慢速车道行驶的车辆", .ban, "借用快速车道超车"⟩⟩
theorem rule_d0d85bf6baa2_35 (a b : Evidence) :
    review check_d0d85bf6baa2_35 a b =
      (interpret check_d0d85bf6baa2_35.first.mode .yes, interpret check_d0d85bf6baa2_35.second.mode .yes) ↔
      (a.applies check_d0d85bf6baa2_35.first = .yes ∧ a.occurrence check_d0d85bf6baa2_35.first = .yes) ∧
      (b.applies check_d0d85bf6baa2_35.second = .yes ∧ b.occurrence check_d0d85bf6baa2_35.second = .yes) :=
  review_iff check_d0d85bf6baa2_35 a b
example : tests check_d0d85bf6baa2_35 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第二十三条（节选）　开发区内的企业终止经营，应按有关规定办理，在清理债权、债务和财产，提出清算报告，缴销营业执照后，投资者的资产可以转让，外商分得的资金可以按规定汇出境外。
同句分段核对可选行为与可选行为
-/
def check_159c8e3f5e67_23 : Rule :=
  ⟨⟨"开发区内的企业终止经营，应按有关规定办理，在清理债权、债务和财产，提出清算报告，缴销营业执照后，投资者的资产", .option, "转让"⟩, ⟨"外商分得的资金", .option, "按规定汇出境外"⟩⟩
theorem rule_159c8e3f5e67_23 (a b : Evidence) :
    review check_159c8e3f5e67_23 a b =
      (interpret check_159c8e3f5e67_23.first.mode .yes, interpret check_159c8e3f5e67_23.second.mode .yes) ↔
      (a.applies check_159c8e3f5e67_23.first = .yes ∧ a.occurrence check_159c8e3f5e67_23.first = .yes) ∧
      (b.applies check_159c8e3f5e67_23.second = .yes ∧ b.occurrence check_159c8e3f5e67_23.second = .yes) :=
  review_iff check_159c8e3f5e67_23 a b
example : tests check_159c8e3f5e67_23 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
