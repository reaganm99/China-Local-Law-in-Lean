import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第七条（节选）　乡、镇人民政府和街道办事处应当根据本地实际组织开展全民阅读促进活动。
乡镇和街道职责
-/
def check_0c6c2b6f14c4_7 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "根据本地实际组织开展全民阅读促进活动", false⟩
theorem rule_0c6c2b6f14c4_7 (xs : List Entry) :
    review check_0c6c2b6f14c4_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c6c2b6f14c4_7 x :=
  witness _ _
example : tests check_0c6c2b6f14c4_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第七条（节选）　居民委员会、村民委员会应当发挥基层群众性自治组织的功能和优势，协助做好养老服务工作。
村居委员会职责
-/
def check_bd1639866ec0_7 : Rule := ⟨.committees, "居民委员会、村民委员会", "发挥基层群众性自治组织的功能和优势，协助做好养老服务工作", false⟩
theorem rule_bd1639866ec0_7 (xs : List Entry) :
    review check_bd1639866ec0_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd1639866ec0_7 x :=
  witness _ _
example : tests check_bd1639866ec0_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当明确安全生产监督管理机构，配备执法检查人员和必要的装备，依法对本辖区内的安全生产工作进行综合监督管理，并指导村民委员会、居民委员会做好安全生产工作。
乡镇和街道职责
-/
def check_a3518b1c0700_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确安全生产监督管理机构，配备执法检查人员和必要的装备，依法对本辖区内的安全生产工作进行综合监督管理，并指导村民委员会、居民委员会做好安全生产工作", false⟩
theorem rule_a3518b1c0700_4 (xs : List Entry) :
    review check_a3518b1c0700_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3518b1c0700_4 x :=
  witness _ _
example : tests check_a3518b1c0700_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照市、县（市、区）人民政府的要求做好山体保护的相关工作。
乡镇和街道职责
-/
def check_7fc810291c8b_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照市、县（市、区）人民政府的要求做好山体保护的相关工作", false⟩
theorem rule_7fc810291c8b_4 (xs : List Entry) :
    review check_7fc810291c8b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7fc810291c8b_4 x :=
  witness _ _
example : tests check_7fc810291c8b_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第十六条（节选）　任何单位和个人不得擅自侵占、移动和损毁山体保护界桩、保护标识。
普遍禁止
-/
def check_7fc810291c8b_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自侵占、移动和损毁山体保护界桩、保护标识", true⟩
theorem rule_7fc810291c8b_16 (xs : List Entry) :
    review check_7fc810291c8b_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7fc810291c8b_16 x :=
  witness _ _
example : tests check_7fc810291c8b_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当落实属地管理责任，负责辖区内房屋使用安全常态化、信息化和网格化管理，配合上级人民政府和有关部门做好房屋使用安全监督管理工作。
乡镇和街道职责
-/
def check_07aa9b60418a_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "落实属地管理责任，负责辖区内房屋使用安全常态化、信息化和网格化管理，配合上级人民政府和有关部门做好房屋使用安全监督管理工作", false⟩
theorem rule_07aa9b60418a_4 (xs : List Entry) :
    review check_07aa9b60418a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_07aa9b60418a_4 x :=
  witness _ _
example : tests check_07aa9b60418a_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第四十条（节选）　乡镇人民政府、街道办事处应当确定专人担任房屋安全管理员，负责辖区内农村村民自建房屋使用安全的巡查等日常监督管理工作。
乡镇和街道职责
-/
def check_07aa9b60418a_40 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "确定专人担任房屋安全管理员，负责辖区内农村村民自建房屋使用安全的巡查等日常监督管理工作", false⟩
theorem rule_07aa9b60418a_40 (xs : List Entry) :
    review check_07aa9b60418a_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_07aa9b60418a_40 x :=
  witness _ _
example : tests check_07aa9b60418a_40 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第四十一条（节选）　乡镇人民政府、街道办事处应当根据日常监督管理情况，建立农村村民自建房屋信息系统，组织、指导农村村民对自建房屋进行日常维护，及时治理存在的安全隐患。
乡镇和街道职责
-/
def check_07aa9b60418a_41 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据日常监督管理情况，建立农村村民自建房屋信息系统，组织、指导农村村民对自建房屋进行日常维护，及时治理存在的安全隐患", false⟩
theorem rule_07aa9b60418a_41 (xs : List Entry) :
    review check_07aa9b60418a_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_07aa9b60418a_41 x :=
  witness _ _
example : tests check_07aa9b60418a_41 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当按照职责，做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_b4325cb4e769_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责，做好本辖区内的文明行为促进工作", false⟩
theorem rule_b4325cb4e769_7 (xs : List Entry) :
    review check_b4325cb4e769_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b4325cb4e769_7 x :=
  witness _ _
example : tests check_b4325cb4e769_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第二十五条（节选）　任何单位或者个人不得侵犯民营经济组织财产权和其他合法权益。
普遍禁止
-/
def check_e5b0635233d0_25 : Rule := ⟨.publicActors, "任何单位或者个人", "侵犯民营经济组织财产权和其他合法权益", true⟩
theorem rule_e5b0635233d0_25 (xs : List Entry) :
    review check_e5b0635233d0_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5b0635233d0_25 x :=
  witness _ _
example : tests check_e5b0635233d0_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当按照职责，做好海上交通安全管理相关工作。
乡镇和街道职责
-/
def check_f8f28f0c95a6_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "按照职责，做好海上交通安全管理相关工作", false⟩
theorem rule_f8f28f0c95a6_4 (xs : List Entry) :
    review check_f8f28f0c95a6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8f28f0c95a6_4 x :=
  witness _ _
example : tests check_f8f28f0c95a6_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第四十六条（节选）　任何单位和个人不得编造、散布有关海上险情或者搜寻救助的虚假信息。
普遍禁止
-/
def check_f8f28f0c95a6_46 : Rule := ⟨.publicActors, "任何单位和个人", "编造、散布有关海上险情或者搜寻救助的虚假信息", true⟩
theorem rule_f8f28f0c95a6_46 (xs : List Entry) :
    review check_f8f28f0c95a6_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8f28f0c95a6_46 x :=
  witness _ _
example : tests check_f8f28f0c95a6_46 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第十四条（节选）　任何单位和个人不得违法占用、损害自然岸线。
普遍禁止
-/
def check_e4c982dcb40d_14 : Rule := ⟨.publicActors, "任何单位和个人", "违法占用、损害自然岸线", true⟩
theorem rule_e4c982dcb40d_14 (xs : List Entry) :
    review check_e4c982dcb40d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4c982dcb40d_14 x :=
  witness _ _
example : tests check_e4c982dcb40d_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第十六条（节选）　任何单位和个人不得毁坏海岸防护设施、沿海防护林、沿海城镇园林和绿地。
普遍禁止
-/
def check_e4c982dcb40d_16 : Rule := ⟨.publicActors, "任何单位和个人", "毁坏海岸防护设施、沿海防护林、沿海城镇园林和绿地", true⟩
theorem rule_e4c982dcb40d_16 (xs : List Entry) :
    review check_e4c982dcb40d_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4c982dcb40d_16 x :=
  witness _ _
example : tests check_e4c982dcb40d_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a71d8ac2662
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当做好本辖区燃放烟花爆竹的管理工作。
乡镇和街道职责
-/
def check_06939bf37118_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区燃放烟花爆竹的管理工作", false⟩
theorem rule_06939bf37118_7 (xs : List Entry) :
    review check_06939bf37118_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_06939bf37118_7 x :=
  witness _ _
example : tests check_06939bf37118_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当配合做好本行政区域内节约用水的相关工作。
乡镇和街道职责
-/
def check_6401d47f0ce9_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合做好本行政区域内节约用水的相关工作", false⟩
theorem rule_6401d47f0ce9_5 (xs : List Entry) :
    review check_6401d47f0ce9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6401d47f0ce9_5 x :=
  witness _ _
example : tests check_6401d47f0ce9_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文节选
第十条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内饮用水水源保护相关工作。
乡镇和街道职责
-/
def check_d9ce413369ea_10 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内饮用水水源保护相关工作", false⟩
theorem rule_d9ce413369ea_10 (xs : List Entry) :
    review check_d9ce413369ea_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d9ce413369ea_10 x :=
  witness _ _
example : tests check_d9ce413369ea_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文节选
第十一条（节选）　任何单位和个人不得毁坏、擅自移动饮用水水源保护区边界地理界标、警示标志和隔离防护设施。
普遍禁止
-/
def check_d9ce413369ea_11 : Rule := ⟨.publicActors, "任何单位和个人", "毁坏、擅自移动饮用水水源保护区边界地理界标、警示标志和隔离防护设施", true⟩
theorem rule_d9ce413369ea_11 (xs : List Entry) :
    review check_d9ce413369ea_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d9ce413369ea_11 x :=
  witness _ _
example : tests check_d9ce413369ea_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
