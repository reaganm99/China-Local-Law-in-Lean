import LocalLaw.FilingRoutes

/- 仅核对同一份报送记录中的备案用途、机构类别和原文指定的具体机构。
报送材料、时限、层级和其他程序另核，不从报送推断已经备案或获批。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FilingRoutes

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第二十六条（节选）　由市人大常委会任命的国家机关工作人员，任职期间死亡的，其职务自然终止，由提名机关报市人大常委会备案。
备案报送路径与载明机关
-/
def check_06b594e3f5ab_26 : Rule :=
  ⟨"由市人大常委会任命的国家机关工作人员，任职期间死亡的，其职务自然终止，由提名机关报", "市人大常委会", .standing⟩
theorem rule_06b594e3f5ab_26 (e : Evidence) :
    review check_06b594e3f5ab_26 e = .matched ↔ confirmed check_06b594e3f5ab_26 e :=
  matched_iff check_06b594e3f5ab_26 e
example : tests check_06b594e3f5ab_26 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文节选
第十五条（节选）　必须责令停产停业的，应当按照法律法规规定的权限和程序执行，并报县以上人民政府备案。
备案报送路径与载明机关
-/
def check_5c8eb3e0c3f6_15 : Rule :=
  ⟨"必须责令停产停业的，应当按照法律法规规定的权限和程序执行，并报", "县以上人民政府", .government⟩
theorem rule_5c8eb3e0c3f6_15 (e : Evidence) :
    review check_5c8eb3e0c3f6_15 e = .matched ↔ confirmed check_5c8eb3e0c3f6_15 e :=
  matched_iff check_5c8eb3e0c3f6_15 e
example : tests check_5c8eb3e0c3f6_15 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第十五条（节选）　(二)勘查单位留用的长观井应造册报送温泉主管部门备案；
备案报送路径与载明机关
-/
def check_dd06532b5e90_15 : Rule :=
  ⟨"(二)勘查单位留用的长观井应造册报送", "温泉主管部门", .department⟩
theorem rule_dd06532b5e90_15 (e : Evidence) :
    review check_dd06532b5e90_15 e = .matched ↔ confirmed check_dd06532b5e90_15 e :=
  matched_iff check_dd06532b5e90_15 e
example : tests check_dd06532b5e90_15 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第九条（节选）　公园内的亭、廊、榭、雕塑等园林建筑小品的建设方案，由市园林绿化主管部门审批后报市城乡规划行政主管部门备案；
备案报送路径与载明机关
-/
def check_db2744900f6b_9 : Rule :=
  ⟨"公园内的亭、廊、榭、雕塑等园林建筑小品的建设方案，由市园林绿化主管部门审批后报", "市城乡规划行政主管部门", .department⟩
theorem rule_db2744900f6b_9 (e : Evidence) :
    review check_db2744900f6b_9 e = .matched ↔ confirmed check_db2744900f6b_9 e :=
  matched_iff check_db2744900f6b_9 e
example : tests check_db2744900f6b_9 =
    [.matched, .outside, .pending, .missing, .pending, .wrongRecipient, .pending,
     .pending, .pending, .matched, .wrongPurpose, .wrongPurpose, .wrongAuthority, .wrongAuthority, .wrongAuthority, .matched, .wrongAuthority, .wrongAuthority, .wrongAuthority, .wrongAuthority] := by rfl

end LocalLaw.Supplement
