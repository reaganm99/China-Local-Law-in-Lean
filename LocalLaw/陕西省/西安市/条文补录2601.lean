import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第四十九条（节选）　违反本条例规定，企业解除职工代表、职工一方协商代表、职工董事、职工监事劳动合同的，由县级以上人力资源和社会保障行政部门责令改正；
责令事项核对
-/
def check_fbb1087d55a0_49 : Rule := ⟨"违反本条例规定，企业解除职工代表、职工一方协商代表、职工董事、职工监事劳动合同的", "县级以上人力资源和社会保障行政部门", "", .unmarked, "改正"⟩
theorem rule_fbb1087d55a0_49 (e : Evidence) :
    review check_fbb1087d55a0_49 e = .matched ↔ matched check_fbb1087d55a0_49 e :=
  matched_iff check_fbb1087d55a0_49 e
example : tests check_fbb1087d55a0_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第四十条（节选）　违反本条例第十八条规定的，由其上级主管部门责令改正，
责令事项核对
-/
def check_7193f0a2cdcc_40 : Rule := ⟨"违反本条例第十八条规定的", "其上级主管部门", "", .unmarked, "改正"⟩
theorem rule_7193f0a2cdcc_40 (e : Evidence) :
    review check_7193f0a2cdcc_40 e = .matched ↔ matched check_7193f0a2cdcc_40 e :=
  matched_iff check_7193f0a2cdcc_40 e
example : tests check_7193f0a2cdcc_40 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第五十六条（节选）　违反本条例第二十五条规定，侵占公园用地，擅自改变用地性质的，由公园行政主管部门责令限期改正，
限期指令核对
-/
def check_429505fb179b_56 : Rule := ⟨"违反本条例第二十五条规定，侵占公园用地，擅自改变用地性质的", "公园行政主管部门", "", .deadline, "改正"⟩
theorem rule_429505fb179b_56 (e : Evidence) :
    review check_429505fb179b_56 e = .matched ↔ matched check_429505fb179b_56 e :=
  matched_iff check_429505fb179b_56 e
example : tests check_429505fb179b_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第三十二条（节选）　违反本条例第十九条第一款规定，设有食堂的单位未制定或者未实施防止食品浪费措施的，由市人民政府指定的部门责令改正，
责令事项核对
-/
def check_c8d13dc5f9ba_32 : Rule := ⟨"违反本条例第十九条第一款规定，设有食堂的单位未制定或者未实施防止食品浪费措施的", "市人民政府指定的部门", "", .unmarked, "改正"⟩
theorem rule_c8d13dc5f9ba_32 (e : Evidence) :
    review check_c8d13dc5f9ba_32 e = .matched ↔ matched check_c8d13dc5f9ba_32 e :=
  matched_iff check_c8d13dc5f9ba_32 e
example : tests check_c8d13dc5f9ba_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第二十四条（节选）　违反本条例规定，砍伐、损毁古树名木的，由古树名木保护行政管理部门责令停止违法行为，
责令事项核对
-/
def check_61d81efdf0f2_24 : Rule := ⟨"违反本条例规定，砍伐、损毁古树名木的", "古树名木保护行政管理部门", "", .unmarked, "停止违法行为"⟩
theorem rule_61d81efdf0f2_24 (e : Evidence) :
    review check_61d81efdf0f2_24 e = .matched ↔ matched check_61d81efdf0f2_24 e :=
  matched_iff check_61d81efdf0f2_24 e
example : tests check_61d81efdf0f2_24 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第四十二条（节选）　违反本条例规定，相关部门未按规定报送勘测规划档案、文物古迹保护档案和建设基础资料档案的，由建设行政管理部门责令改正；
责令事项核对
-/
def check_9c186aef0df5_42 : Rule := ⟨"违反本条例规定，相关部门未按规定报送勘测规划档案、文物古迹保护档案和建设基础资料档案的", "建设行政管理部门", "", .unmarked, "改正"⟩
theorem rule_9c186aef0df5_42 (e : Evidence) :
    review check_9c186aef0df5_42 e = .matched ↔ matched check_9c186aef0df5_42 e :=
  matched_iff check_9c186aef0df5_42 e
example : tests check_9c186aef0df5_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第六十八条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由城市管理部门责令停止建设，
责令事项核对
-/
def check_c9ea1e6622f2_68 : Rule := ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "城市管理部门", "", .unmarked, "停止建设"⟩
theorem rule_c9ea1e6622f2_68 (e : Evidence) :
    review check_c9ea1e6622f2_68 e = .matched ↔ matched check_c9ea1e6622f2_68 e :=
  matched_iff check_c9ea1e6622f2_68 e
example : tests check_c9ea1e6622f2_68 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第七十四条（节选）　施工单位为违法建设项目进行施工的，或者未按规划审批要求和设计进行施工的，由城市管理部门责令停止施工，
责令事项核对
-/
def check_c9ea1e6622f2_74 : Rule := ⟨"施工单位为违法建设项目进行施工的，或者未按规划审批要求和设计进行施工的", "城市管理部门", "", .unmarked, "停止施工"⟩
theorem rule_c9ea1e6622f2_74 (e : Evidence) :
    review check_c9ea1e6622f2_74 e = .matched ↔ matched check_c9ea1e6622f2_74 e :=
  matched_iff check_c9ea1e6622f2_74 e
example : tests check_c9ea1e6622f2_74 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第三十四条（节选）　违反本条例第十九条第一款规定，建设单位在综合管廊工程竣工后，未组织竣工验收或者竣工验收不合格交付使用的，由住房建设行政主管部门责令改正，
责令事项核对
-/
def check_917b78c19c03_34 : Rule := ⟨"违反本条例第十九条第一款规定，建设单位在综合管廊工程竣工后，未组织竣工验收或者竣工验收不合格交付使用的", "住房建设行政主管部门", "", .unmarked, "改正"⟩
theorem rule_917b78c19c03_34 (e : Evidence) :
    review check_917b78c19c03_34 e = .matched ↔ matched check_917b78c19c03_34 e :=
  matched_iff check_917b78c19c03_34 e
example : tests check_917b78c19c03_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第四十二条（节选）　违反本条例规定，建设工程项目的绿地率未达到规定标准的，由城市管理部门责令限期改正；
限期指令核对
-/
def check_b6800c02fabb_42 : Rule := ⟨"违反本条例规定，建设工程项目的绿地率未达到规定标准的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_b6800c02fabb_42 (e : Evidence) :
    review check_b6800c02fabb_42 e = .matched ↔ matched check_b6800c02fabb_42 e :=
  matched_iff check_b6800c02fabb_42 e
example : tests check_b6800c02fabb_42 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第五十九条（节选）　违反本条例第二十八条、第二十九条规定，有关行政管理部门在控制保护区、建设控制区作出行政许可前未书面征求城市轨道交通管理机构意见的，由市人民政府责令改正；
责令事项核对
-/
def check_8b2372de0ece_59 : Rule := ⟨"违反本条例第二十八条、第二十九条规定，有关行政管理部门在控制保护区、建设控制区作出行政许可前未书面征求城市轨道交通管理机构意见的", "市人民政府", "", .unmarked, "改正"⟩
theorem rule_8b2372de0ece_59 (e : Evidence) :
    review check_8b2372de0ece_59 e = .matched ↔ matched check_8b2372de0ece_59 e :=
  matched_iff check_8b2372de0ece_59 e
example : tests check_8b2372de0ece_59 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第二十七条（节选）　违反本规定第二十五条第一项、第二项规定，占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散行为，或者占用、堵塞、封闭消防车通道，妨碍消防车通行的，由消防救援部门责令改正，
责令事项核对
-/
def check_077758eb21d3_27 : Rule := ⟨"违反本规定第二十五条第一项、第二项规定，占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散行为，或者占用、堵塞、封闭消防车通道，妨碍消防车通行的", "消防救援部门", "", .unmarked, "改正"⟩
theorem rule_077758eb21d3_27 (e : Evidence) :
    review check_077758eb21d3_27 e = .matched ↔ matched check_077758eb21d3_27 e :=
  matched_iff check_077758eb21d3_27 e
example : tests check_077758eb21d3_27 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第六十一条（节选）　违反本条例第十九条第四项、第二十一条规定，未将建筑垃圾运输至经批准的消纳、综合利用场地或者建筑垃圾运输人向非指定场地倾倒建筑垃圾的，由城市管理部门责令限期改正，
限期指令核对
-/
def check_d115a318d2bd_61 : Rule := ⟨"违反本条例第十九条第四项、第二十一条规定，未将建筑垃圾运输至经批准的消纳、综合利用场地或者建筑垃圾运输人向非指定场地倾倒建筑垃圾的", "城市管理部门", "", .deadline, "改正"⟩
theorem rule_d115a318d2bd_61 (e : Evidence) :
    review check_d115a318d2bd_61 e = .matched ↔ matched check_d115a318d2bd_61 e :=
  matched_iff check_d115a318d2bd_61 e
example : tests check_d115a318d2bd_61 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第六十三条（节选）　违反本条例第三十条规定，建筑垃圾消纳场擅自关闭或者拒绝消纳建筑垃圾的，由城市管理部门责令改正，
责令事项核对
-/
def check_d115a318d2bd_63 : Rule := ⟨"违反本条例第三十条规定，建筑垃圾消纳场擅自关闭或者拒绝消纳建筑垃圾的", "城市管理部门", "", .unmarked, "改正"⟩
theorem rule_d115a318d2bd_63 (e : Evidence) :
    review check_d115a318d2bd_63 e = .matched ↔ matched check_d115a318d2bd_63 e :=
  matched_iff check_d115a318d2bd_63 e
example : tests check_d115a318d2bd_63 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第五十六条（节选）　违反本条例第二十条第一款规定，未取得施工许可证擅自施工的，由住房建设行政主管部门责令停止施工，
责令事项核对
-/
def check_f4013dba9c85_56 : Rule := ⟨"违反本条例第二十条第一款规定，未取得施工许可证擅自施工的", "住房建设行政主管部门", "", .unmarked, "停止施工"⟩
theorem rule_f4013dba9c85_56 (e : Evidence) :
    review check_f4013dba9c85_56 e = .matched ↔ matched check_f4013dba9c85_56 e :=
  matched_iff check_f4013dba9c85_56 e
example : tests check_f4013dba9c85_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文节选
第十六条（节选）　具有为老年人提供优待服务义务的单位，未按照本规定履行优待服务义务的，由有关主管部门责令改正；
责令事项核对
-/
def check_6506d34250ff_16 : Rule := ⟨"具有为老年人提供优待服务义务的单位，未按照本规定履行优待服务义务的", "有关主管部门", "", .unmarked, "改正"⟩
theorem rule_6506d34250ff_16 (e : Evidence) :
    review check_6506d34250ff_16 e = .matched ↔ matched check_6506d34250ff_16 e :=
  matched_iff check_6506d34250ff_16 e
example : tests check_6506d34250ff_16 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第七十二条（节选）　导游、领队违反本条例第四十条第一款规定，未取得导游证或者不具备领队条件从事导游、领队活动的，由文化旅游主管部门责令改正，
责令事项核对
-/
def check_14146639e4df_72 : Rule := ⟨"导游、领队违反本条例第四十条第一款规定，未取得导游证或者不具备领队条件从事导游、领队活动的", "文化旅游主管部门", "", .unmarked, "改正"⟩
theorem rule_14146639e4df_72 (e : Evidence) :
    review check_14146639e4df_72 e = .matched ↔ matched check_14146639e4df_72 e :=
  matched_iff check_14146639e4df_72 e
example : tests check_14146639e4df_72 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第四十七条（节选）　违反本条例第十六条规定，销售不符合本市执行标准的机动车或者非道路移动机械燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂及其他添加剂的，由市场监督管理部门责令改正，
责令事项核对
-/
def check_ae33cec9d551_47 : Rule := ⟨"违反本条例第十六条规定，销售不符合本市执行标准的机动车或者非道路移动机械燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂及其他添加剂的", "市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_ae33cec9d551_47 (e : Evidence) :
    review check_ae33cec9d551_47 e = .matched ↔ matched check_ae33cec9d551_47 e :=
  matched_iff check_ae33cec9d551_47 e
example : tests check_ae33cec9d551_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第五十一条（节选）　违反本条例第二十六条规定，以临时更换机动车排气污染控制装置等弄虚作假方式进行排放检验的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_ae33cec9d551_51 : Rule := ⟨"违反本条例第二十六条规定，以临时更换机动车排气污染控制装置等弄虚作假方式进行排放检验的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_ae33cec9d551_51 (e : Evidence) :
    review check_ae33cec9d551_51 e = .matched ↔ matched check_ae33cec9d551_51 e :=
  matched_iff check_ae33cec9d551_51 e
example : tests check_ae33cec9d551_51 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第五十二条（节选）　违反本条例第三十四条规定，非道路移动机械未进行编码登记的，由生态环境主管部门责令改正，
责令事项核对
-/
def check_ae33cec9d551_52 : Rule := ⟨"违反本条例第三十四条规定，非道路移动机械未进行编码登记的", "生态环境主管部门", "", .unmarked, "改正"⟩
theorem rule_ae33cec9d551_52 (e : Evidence) :
    review check_ae33cec9d551_52 e = .matched ↔ matched check_ae33cec9d551_52 e :=
  matched_iff check_ae33cec9d551_52 e
example : tests check_ae33cec9d551_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第四十五条（节选）　违反本条例第二十条、第二十一条规定，施工单位在施工中使用不符合工程质量要求的建筑材料和构件的，或者不按照工程设计图纸和施工技术标准施工的，由住房建设行政主管部门责令改正，
责令事项核对
-/
def check_d93acc19c5bc_45 : Rule := ⟨"违反本条例第二十条、第二十一条规定，施工单位在施工中使用不符合工程质量要求的建筑材料和构件的，或者不按照工程设计图纸和施工技术标准施工的", "住房建设行政主管部门", "", .unmarked, "改正"⟩
theorem rule_d93acc19c5bc_45 (e : Evidence) :
    review check_d93acc19c5bc_45 e = .matched ↔ matched check_d93acc19c5bc_45 e :=
  matched_iff check_d93acc19c5bc_45 e
example : tests check_d93acc19c5bc_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第四十八条（节选）　违反本条例第三十五条第二款规定，未取得资质证书或者超越资质等级承接施工的，由住房建设行政主管部门责令停止违法行为，
责令事项核对
-/
def check_d93acc19c5bc_48 : Rule := ⟨"违反本条例第三十五条第二款规定，未取得资质证书或者超越资质等级承接施工的", "住房建设行政主管部门", "", .unmarked, "停止违法行为"⟩
theorem rule_d93acc19c5bc_48 (e : Evidence) :
    review check_d93acc19c5bc_48 e = .matched ↔ matched check_d93acc19c5bc_48 e :=
  matched_iff check_d93acc19c5bc_48 e
example : tests check_d93acc19c5bc_48 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
